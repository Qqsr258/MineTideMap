"""
Automated Monster-Tide Room-Graph Flow-Field Baker (`mttide:field_*` + `WaveSteps` + `ChaseRange`).
Decomposes walkable surfaces into convex rectangular rooms, extracts Format-A/B doorway portals,
solves exact gate-bitmask All-Pairs Shortest-Path routing tables across all 2^G switchyard states,
and compresses policy pages into deduplicated 16-slot `mttide:field_pool` groups.
"""
from __future__ import annotations
import heapq
import math
from collections import defaultdict
from dataclasses import dataclass
from typing import Optional
from .schema import AABB, MapSpec
from .validator import base_block_id, is_air_or_passable, is_solid_hull_blocker, is_stair_or_bottom_slab, is_walkable_support
from .voxel import VoxelGrid


@dataclass
class Room:
    room_id: int
    y: int
    x1: int
    z1: int
    x2: int
    z2: int
    is_plain: bool       # +1,000,000 in field_columns (enables WaveSteps native NMS room LOS & same_room)
    is_flat: bool        # listed in field_exits.flat
    gate_bit: Optional[int] = None

    @property
    def center(self) -> tuple[float, float, float]:
        return ((self.x1 + self.x2 + 1) * 0.5, float(self.y), (self.z1 + self.z2 + 1) * 0.5)


@dataclass
class RoomExit:
    choice_idx: int
    dst_room: int
    nbt_ints: list[int]          # 7 ints (Format A) or 10 ints (Format B wide flat portal)
    mid_pos: tuple[float, float, float]
    required_gate_bits: int      # bitmask of gates that must be OPEN (1) to traverse this exit


@dataclass
class FlowFieldResult:
    rooms: list[Room]
    cell_to_room: dict[tuple[int, int, int], int]
    portal_0_exit_room: int
    portal_1_exit_room: int
    portal_0_spawn_room: int
    portal_1_spawn_room: int
    ground_blocks: set[str]
    clear_blocks: set[str]
    field_load_lines: list[str]
    pool_count: int


def bake_flowfield(grid: VoxelGrid, spec: MapSpec, max_room_span: int = 12) -> FlowFieldResult:
    """
    Bakes the complete `mttide:maps/<slug>/field/load.mcfunction` room-graph flow-field for `spec`.
    """
    b = grid.bounds
    if b.y1 < 0 or b.y2 >= 128:
        raise ValueError(f"mttide/WaveSteps y%128 encoding requires 0 <= y < 128, got {b.y1}..{b.y2}")

    safe_boxes: list[AABB] = list(spec.north_base.safe_boxes) + list(spec.east_base.safe_boxes)
    gate_boxes: list[tuple[int, AABB]] = [(g.bit_index, g.barrier_box) for g in spec.gates]

    def in_team_base(x: int, y: int, z: int) -> bool:
        return any(sb.contains(x, y, z) for sb in safe_boxes)

    def gate_bit_at(x: int, y: int, z: int) -> Optional[int]:
        for bit, gb in gate_boxes:
            if gb.contains(x, y, z) or gb.contains(x, y + 1, z):
                return bit
        return None

    def in_any_gate_block(x: int, y: int, z: int) -> bool:
        return any(gb.contains(x, y, z) for _, gb in gate_boxes)

    def permeable_open(x: int, y: int, z: int) -> bool:
        if in_any_gate_block(x, y, z):
            return True
        return not is_solid_hull_blocker(grid.get(x, y, z))

    # 1. Discover all walkable cells outside team bases (seeded from tide portals + interior walkable space)
    ground_blocks: set[str] = set()
    clear_blocks: set[str] = set()
    # Map (x, y, z) -> (is_plain, gate_bit)
    walkable_info: dict[tuple[int, int, int], tuple[bool, Optional[int]]] = {}

    for y in range(b.y1 + 1, b.y2):
        for z in range(b.z1 + 1, b.z2):
            for x in range(b.x1 + 1, b.x2):
                if in_team_base(x, y, z):
                    continue
                if not permeable_open(x, y, z) or not permeable_open(x, y + 1, z):
                    continue
                if in_any_gate_block(x, y - 1, z):
                    continue
                below_state = grid.get(x, y - 1, z)
                plain_sup = is_walkable_support(below_state)
                stair_sup = is_stair_or_bottom_slab(below_state)
                if not (plain_sup or stair_sup):
                    continue
                gbit = gate_bit_at(x, y, z)
                walkable_info[(x, y, z)] = (plain_sup and not stair_sup, gbit)
                ground_blocks.add(base_block_id(below_state))
                for cy in (y, y + 1):
                    if not in_any_gate_block(x, cy, z):
                        st = grid.get(x, cy, z)
                        if is_air_or_passable(st):
                            clear_blocks.add(base_block_id(st))

    # Filter to connected component(s) reachable from tide portals or adjacent to bases so sealed decorative voids are ignored
    adj_seeds = [
        spec.tide.portal_0.spawn_pos,
        spec.tide.portal_0.exit_pos,
        spec.tide.portal_1.spawn_pos,
        spec.tide.portal_1.exit_pos,
    ]
    for s in adj_seeds:
        if s not in walkable_info:
            raise RuntimeError(f"Tide portal cell {s} is not monster-walkable outside team bases!")

    reachable_cells: set[tuple[int, int, int]] = set()
    stack = list(adj_seeds)
    while stack:
        cx, cy, cz = stack.pop()
        if (cx, cy, cz) in reachable_cells:
            continue
        reachable_cells.add((cx, cy, cz))
        for dx, dz in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            nx, nz = cx + dx, cz + dz
            for ny in (cy, cy + 1, cy - 1):
                if (nx, ny, nz) not in walkable_info or (nx, ny, nz) in reachable_cells:
                    continue
                if ny == cy + 1 and not permeable_open(cx, cy + 2, cz):
                    continue
                if ny == cy - 1 and not permeable_open(nx, cy + 1, nz):
                    continue
                stack.append((nx, ny, nz))

    walkable_info = {k: v for k, v in walkable_info.items() if k in reachable_cells}

    # 2. 2D Greedy Rectangular Room Decomposition per Y-slice
    rooms: list[Room] = []
    cell_to_room: dict[tuple[int, int, int], int] = {}

    by_y: dict[int, list[tuple[int, int]]] = defaultdict(list)
    for (x, y, z) in sorted(walkable_info.keys()):
        by_y[y].append((x, z))

    for y in sorted(by_y.keys()):
        coords = set(by_y[y])
        assigned: set[tuple[int, int]] = set()
        for (x, z) in sorted(coords):
            if (x, z) in assigned:
                continue
            is_plain, gbit = walkable_info[(x, y, z)]
            if not is_plain:
                # 1x1 step/stair room
                rid = len(rooms)
                rooms.append(Room(rid, y, x, z, x, z, is_plain=False, is_flat=False, gate_bit=gbit))
                cell_to_room[(x, y, z)] = rid
                assigned.add((x, z))
                continue

            # Greedy 2D rectangle expansion with identical (is_plain=True, gbit)
            dx = 1
            while dx < max_room_span and (x + dx, z) in coords and (x + dx, z) not in assigned:
                p2, g2 = walkable_info[(x + dx, y, z)]
                if not p2 or g2 != gbit:
                    break
                dx += 1

            dz = 1
            while dz < max_room_span:
                ok = True
                for ox in range(dx):
                    c2 = (x + ox, z + dz)
                    if c2 not in coords or c2 in assigned:
                        ok = False
                        break
                    p2, g2 = walkable_info[(x + ox, y, z + dz)]
                    if not p2 or g2 != gbit:
                        ok = False
                        break
                if not ok:
                    break
                dz += 1

            rid = len(rooms)
            rooms.append(Room(rid, y, x, z, x + dx - 1, z + dz - 1, is_plain=True, is_flat=True, gate_bit=gbit))
            for oz in range(dz):
                for ox in range(dx):
                    assigned.add((x + ox, z + oz))
                    cell_to_room[(x + ox, y, z + oz)] = rid

    num_rooms = len(rooms)

    # 3. Extract Room Adjacency & Format-A / Format-B Doorway Exits
    # Group transitions by (src_room, dst_room, direction_code, dy)
    # direction_code: 1=+X, 2=-X, 3=+Z, 4=-Z
    raw_borders: dict[tuple[int, int, int, int], list[tuple[tuple[int, int, int], tuple[int, int, int]]]] = defaultdict(list)

    for (x, y, z), src_r in cell_to_room.items():
        for dir_code, (dx, dz) in ((1, (1, 0)), (2, (-1, 0)), (3, (0, 1)), (4, (0, -1))):
            nx, nz = x + dx, z + dz
            for dy in (0, 1, -1):
                ny = y + dy
                dst_r = cell_to_room.get((nx, ny, nz))
                if dst_r is None or dst_r == src_r:
                    continue
                if dy == 1 and not permeable_open(x, y + 2, z):
                    continue
                if dy == -1 and not permeable_open(nx, y + 1, nz):
                    continue
                raw_borders[(src_r, dst_r, dir_code, dy)].append(((x, y, z), (nx, ny, nz)))

    exits_by_room: list[list[RoomExit]] = [[] for _ in range(num_rooms)]
    for (src_r, dst_r, dir_code, dy), pairs in sorted(raw_borders.items()):
        pairs.sort()
        r_src = rooms[src_r]
        r_dst = rooms[dst_r]
        req_mask = 0
        if r_src.gate_bit is not None:
            req_mask |= 1 << r_src.gate_bit
        if r_dst.gate_bit is not None:
            req_mask |= 1 << r_dst.gate_bit

        if dy == 0 and r_src.is_flat and r_dst.is_flat:
            # Split into contiguous 1D doorway runs and emit Format B wide portals!
            runs: list[list[tuple[tuple[int, int, int], tuple[int, int, int]]]] = []
            for p in pairs:
                if not runs:
                    runs.append([p])
                else:
                    prev_u = runs[-1][-1][0]
                    cur_u = p[0]
                    # Contiguous along Z for +X/-X (dir 1,2), or along X for +Z/-Z (dir 3,4)
                    step_ok = (
                        (dir_code in (1, 2) and cur_u[0] == prev_u[0] and cur_u[2] == prev_u[2] + 1)
                        or (dir_code in (3, 4) and cur_u[2] == prev_u[2] and cur_u[0] == prev_u[0] + 1)
                    )
                    if step_ok:
                        runs[-1].append(p)
                    else:
                        runs.append([p])
            for run in runs:
                mid_u, mid_v = run[len(run) // 2]
                if dir_code in (1, 2):
                    lo = run[0][0][2] * 100 + 50
                    hi = run[-1][0][2] * 100 + 50
                    plane = (mid_u[0] + 1) * 100 if dir_code == 1 else mid_u[0] * 100
                else:
                    lo = run[0][0][0] * 100 + 50
                    hi = run[-1][0][0] * 100 + 50
                    plane = (mid_u[2] + 1) * 100 if dir_code == 3 else mid_u[2] * 100
                nbt = [mid_u[0], mid_u[1], mid_u[2], mid_v[0], mid_v[1], mid_v[2], dir_code, lo, hi, plane]
                cidx = len(exits_by_room[src_r])
                mid_pos = ((mid_u[0] + mid_v[0] + 1) * 0.5, float(mid_u[1]), (mid_u[2] + mid_v[2] + 1) * 0.5)
                exits_by_room[src_r].append(RoomExit(cidx, dst_r, nbt, mid_pos, req_mask))
        else:
            # Stepped or stair transition: emit Format A point exit(s) (pick median representative per contiguous segment)
            mid_u, mid_v = pairs[len(pairs) // 2]
            nbt = [mid_u[0], mid_u[1], mid_u[2], mid_v[0], mid_v[1], mid_v[2], 0]
            cidx = len(exits_by_room[src_r])
            mid_pos = ((mid_u[0] + mid_v[0] + 1) * 0.5, (mid_u[1] + mid_v[1]) * 0.5, (mid_u[2] + mid_v[2] + 1) * 0.5)
            exits_by_room[src_r].append(RoomExit(cidx, dst_r, nbt, mid_pos, req_mask))

    # Build reverse adjacency for fast backward Dijkstra per destination room
    rev_adj: list[list[tuple[int, int, float, int]]] = [[] for _ in range(num_rooms)]
    for src_r in range(num_rooms):
        c_src = rooms[src_r].center
        for ex in exits_by_room[src_r]:
            c_dst = rooms[ex.dst_room].center
            w = math.dist(c_src, ex.mid_pos) + math.dist(ex.mid_pos, c_dst) + 0.05
            rev_adj[ex.dst_room].append((src_r, ex.choice_idx, w, ex.required_gate_bits))

    # 4. Solve All-Pairs Shortest-Path Policy Table across all M = 2^G gate bitmasks
    num_gates = len(spec.gates)
    num_masks = 1 << num_gates
    num_pages = (num_rooms + 15) // 16

    # policy_choice[src][mask][dest]
    INF = 1e18
    # Deduplicated 16-int tuple pool
    pool_map: dict[tuple[int, ...], int] = {}
    pool_list: list[tuple[int, ...]] = []

    def intern_page(page_tuple: tuple[int, ...]) -> int:
        pid = pool_map.get(page_tuple)
        if pid is None:
            pid = len(pool_list)
            pool_map[page_tuple] = pid
            pool_list.append(page_tuple)
        return pid

    # Preallocate policy_choices[mask][src][dest] for current mask to minimize RAM
    policy_pages: list[list[list[int]]] = [[[] for _ in range(num_masks)] for _ in range(num_rooms)]

    for mask in range(num_masks):
        # Matrix choices_for_mask[src][dest]
        choices_for_mask = [[-1] * num_rooms for _ in range(num_rooms)]
        for dest in range(num_rooms):
            choices_for_mask[dest][dest] = -2
            # If dest itself is inside a closed gate, nothing can enter it
            dest_gbit = rooms[dest].gate_bit
            if dest_gbit is not None and (mask & (1 << dest_gbit)) == 0:
                continue
            dist = [INF] * num_rooms
            dist[dest] = 0.0
            pq: list[tuple[float, int]] = [(0.0, dest)]
            while pq:
                d_u, u = heapq.heappop(pq)
                if d_u > dist[u]:
                    continue
                for prev_r, choice_idx, w, req_bits in rev_adj[u]:
                    if (req_bits & mask) != req_bits:
                        continue
                    nd = d_u + w
                    if nd + 1e-9 < dist[prev_r]:
                        dist[prev_r] = nd
                        choices_for_mask[prev_r][dest] = choice_idx
                        heapq.heappush(pq, (nd, prev_r))

        for src in range(num_rooms):
            row = choices_for_mask[src]
            pages_for_src_mask: list[int] = []
            for p in range(num_pages):
                sl = row[p * 16 : (p + 1) * 16]
                if len(sl) < 16:
                    sl = sl + [-1] * (16 - len(sl))
                pages_for_src_mask.append(intern_page(tuple(sl)))
            policy_pages[src][mask] = pages_for_src_mask

    # 5. Format `mttide:maps/<slug>/field/load.mcfunction`
    lines: list[str] = [
        "scoreboard objectives add mt.field dummy",
        "scoreboard objectives add mt.fmx dummy",
        "scoreboard objectives add mt.fmy dummy",
        "scoreboard objectives add mt.fmz dummy",
        "scoreboard objectives add mt.fmask dummy",
        "scoreboard objectives add mt.fbeat dummy",
        "scoreboard objectives add mt.fd0 dummy",
        "scoreboard objectives add mt.fd1 dummy",
        "scoreboard objectives add mt.fd2 dummy",
        "scoreboard objectives add mt.fd3 dummy",
        "scoreboard objectives add mt.fd4 dummy",
        "scoreboard objectives add mt.fturn dummy",
        "scoreboard objectives add mt.ftrial dummy",
        "scoreboard objectives add mt.frx dummy",
        "scoreboard objectives add mt.frz dummy",
        "scoreboard objectives add mt.falign dummy",
        "scoreboard objectives add mt.fcx dummy",
        "scoreboard objectives add mt.fcy dummy",
        "scoreboard objectives add mt.fcz dummy",
        "scoreboard objectives add mt.fepoch dummy",
        "scoreboard objectives add mt.fregion dummy",
        "scoreboard objectives add mt.fgx dummy",
        "scoreboard objectives add mt.fgy dummy",
        "scoreboard objectives add mt.fgz dummy",
        "scoreboard players set #10 mt.field 10",
        "scoreboard players set #16 mt.field 16",
        "scoreboard players set #64 mt.field 64",
        "scoreboard players set #100 mt.field 100",
        "scoreboard players set #128 mt.field 128",
        "scoreboard players set #1000 mt.field 1000",
        "scoreboard players set #1000000 mt.field 1000000",
        "data modify storage mttide:field_pool _reset set value 1b",
        "data remove storage mttide:field_pool _reset",
    ]

    # Emit field_pool groups g0, g1, ... (64 pools per group)
    num_groups = (len(pool_list) + 63) // 64
    for g in range(num_groups):
        entries = []
        for pid in range(g * 64, min(len(pool_list), (g + 1) * 64)):
            arr_str = ",".join(str(v) for v in pool_list[pid])
            entries.append(f"p{pid}:[I;{arr_str}]")
        lines.append(f"data modify storage mttide:field_pool g{g} set value {{{','.join(entries)}}}")

    # Clear and emit field_policy & field_exits
    lines.append("data modify storage mttide:field_policy _ clear_ marker" if False else "data remove storage mttide:field_exits flat")
    for src in range(num_rooms):
        mask_arrays = []
        for mask in range(num_masks):
            p_arr = ",".join(str(v) for v in policy_pages[src][mask])
            mask_arrays.append(f"[I;{p_arr}]")
        lines.append(f"data modify storage mttide:field_policy s{src} set value [{','.join(mask_arrays)}]")
        if exits_by_room[src]:
            ex_strs = [f"[I;{','.join(str(v) for v in ex.nbt_ints)}]" for ex in exits_by_room[src]]
            lines.append(f"data modify storage mttide:field_exits s{src} set value [{','.join(ex_strs)}]")
        else:
            lines.append(f"data modify storage mttide:field_exits s{src} set value []")

    flat_entries = [f"s{r.room_id}:1b" for r in rooms if r.is_flat]
    lines.append(f"data modify storage mttide:field_exits flat set value {{{','.join(flat_entries)}}}")

    # Emit field_columns current (batched ~60 X_Z columns per merge command to keep lines compact & fast)
    lines.append("data modify storage mttide:field_columns current set value {}")
    cols: dict[tuple[int, int], list[tuple[int, int]]] = defaultdict(list)
    for (x, y, z), rid in sorted(cell_to_room.items()):
        r = rooms[rid]
        encoded = (1000000 if r.is_plain else 0) + rid * 128 + y
        cols[(x, z)].append((y, encoded))

    col_items = sorted(cols.items())
    batch_size = 64
    for i in range(0, len(col_items), batch_size):
        chunk = col_items[i : i + batch_size]
        parts = []
        for (x, z), yvals in chunk:
            ystr = ",".join(f"y{yv}:{enc}" for yv, enc in sorted(yvals))
            parts.append(f"c{x}_{z}:{{{ystr}}}")
        lines.append(f"data modify storage mttide:field_columns current merge value {{{','.join(parts)}}}")

    return FlowFieldResult(
        rooms=rooms,
        cell_to_room=cell_to_room,
        portal_0_exit_room=cell_to_room[spec.tide.portal_0.exit_pos],
        portal_1_exit_room=cell_to_room[spec.tide.portal_1.exit_pos],
        portal_0_spawn_room=cell_to_room[spec.tide.portal_0.spawn_pos],
        portal_1_spawn_room=cell_to_room[spec.tide.portal_1.spawn_pos],
        ground_blocks=ground_blocks,
        clear_blocks=clear_blocks,
        field_load_lines=lines,
        pool_count=len(pool_list),
    )
