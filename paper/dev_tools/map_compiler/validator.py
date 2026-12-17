"""
100% Physical Enclosure Verifier (Anti-Wind-Charge Out-of-Bounds Flood-Fill),
Anti-"Thunder Great Wall" Ceiling Headroom & Illumination Verifier,
Embedded Ore-Vein Verifier (>=3 Solid Adjacent Host-Rock Faces + Unobstructed Raycast Mining Reach),
and Competitive Gameplay Topology Validator ("Fast-Out / Slow-Back + Choke Cut-Set + Cover Density").
"""
from __future__ import annotations

import math
from collections import deque
from dataclasses import dataclass

from .schema import AABB, MapSpec
from .voxel import AIR, VoxelGrid


class MapValidationError(RuntimeError):
    """Raised when a map fails physical enclosure, spatial aesthetics, ore embedding, or gameplay topology guardrails."""


class EnclosureLeakError(MapValidationError):
    """Raised when any interior reachable cell leaks to the outer boundary of ArenaBounds."""


def base_block_id(block_state: str) -> str:
    """Strips `[prop=val]` and `{nbt}` from a block state string."""
    s = block_state.split("[", 1)[0].split("{", 1)[0]
    return s if ":" in s else f"minecraft:{s}"


# Non-solid blocks through which a player, pearl, arrow, or wind-charge impulse could pass or stand
PASSABLE_BLOCKS = {
    "minecraft:air",
    "minecraft:cave_air",
    "minecraft:void_air",
    "minecraft:light",
    "minecraft:rail",
    "minecraft:powered_rail",
    "minecraft:detector_rail",
    "minecraft:activator_rail",
    "minecraft:heavy_weighted_pressure_plate",
    "minecraft:light_weighted_pressure_plate",
    "minecraft:stone_pressure_plate",
    "minecraft:polished_blackstone_pressure_plate",
    "minecraft:polished_blackstone_button",
    "minecraft:stone_button",
    "minecraft:oak_button",
    "minecraft:spruce_button",
    "minecraft:lever",
    "minecraft:tripwire",
    "minecraft:tripwire_hook",
    "minecraft:redstone_wire",
    "minecraft:soul_torch",
    "minecraft:torch",
    "minecraft:wall_torch",
    "minecraft:soul_wall_torch",
    "minecraft:redstone_torch",
    "minecraft:redstone_wall_torch",
    "minecraft:ladder",
    "minecraft:vine",
    "minecraft:twisting_vines",
    "minecraft:weeping_vines",
    "minecraft:glow_lichen",
    "minecraft:spruce_sign",
    "minecraft:spruce_wall_sign",
    "minecraft:oak_sign",
    "minecraft:oak_wall_sign",
    "minecraft:warped_sign",
    "minecraft:warped_wall_sign",
    "minecraft:crimson_sign",
    "minecraft:crimson_wall_sign",
    "minecraft:bamboo_sign",
    "minecraft:bamboo_wall_sign",
}

FORBIDDEN_MUSHROOM_BLOCKS = {
    "minecraft:mycelium",
    "minecraft:mushroom_stem",
    "minecraft:brown_mushroom_block",
    "minecraft:red_mushroom_block",
    "minecraft:brown_mushroom",
    "minecraft:red_mushroom",
    "minecraft:shroomlight",
}

MINEABLE_ORE_BLOCKS = {
    "minecraft:deepslate_iron_ore",
    "minecraft:deepslate_gold_ore",
    "minecraft:deepslate_diamond_ore",
    "minecraft:deepslate_emerald_ore",
}

LIGHT_EMITTING_BASE_BLOCKS = {
    "minecraft:sea_lantern",
    "minecraft:ochre_froglight",
    "minecraft:verdant_froglight",
    "minecraft:pearlescent_froglight",
    "minecraft:glowstone",
    "minecraft:lantern",
    "minecraft:soul_lantern",
    "minecraft:end_rod",
    "minecraft:jack_o_lantern",
    "minecraft:beacon",
    "minecraft:conduit",
    "minecraft:crying_obsidian",
    "minecraft:magma_block",
    "minecraft:amethyst_cluster",
    "minecraft:large_amethyst_bud",
}

# Hard Architectural & Ore-Embedding Redlines (Task 3.2)
MAX_ALLOWED_WALKABLE_HEADROOM = 14     # Central hall net height <= 14 blocks (NEVER 20+ Thunder Great Walls!)
MAX_P90_WALKABLE_HEADROOM = 12         # 90% of walkable cells <= 12 blocks net height
MIN_COMPACT_HEADROOM_RATIO = 0.50      # >= 50% of walkable cells must be compact tunnels/galleries (<= 7 blocks)
MIN_ORE_SOLID_FACES = 3                # Every OreNode must touch >= 3 non-air solid host-rock/vein neighbors
MAX_ORE_SOLID_FACES = 5                # Every OreNode must expose 1..3 faces for mining
MIN_COVER_ADJACENT_RATIO = 0.34        # >= 34% of arena walkable cells adjacent to tactical cover/pillars/walls
MAX_STRAIGHT_RUN_P95 = 32              # 95th-percentile unbroken straight walkable line <= 32 blocks (no long sniper grids)
MAX_LIGHT_DISTANCE = 12                # 100% of walkable cells must have a light source within <= 12 blocks


def is_light_block(block_state: str) -> bool:
    bid = base_block_id(block_state)
    if bid in LIGHT_EMITTING_BASE_BLOCKS:
        return True
    if "copper_bulb" in bid and "lit=true" in block_state:
        return True
    if bid == "minecraft:light" and "level=0" not in block_state:
        return True
    if bid in ("minecraft:blast_furnace", "minecraft:furnace", "minecraft:smoker", "minecraft:redstone_lamp") and "lit=true" in block_state:
        return True
    return False


def is_air_or_passable(block_state: str) -> bool:
    bid = base_block_id(block_state).lower()
    if bid in PASSABLE_BLOCKS:
        return True
    if bid.endswith(("_carpet", "_banner", "_button", "_sign", "_pressure_plate")):
        return True
    return False


def is_solid_hull_blocker(block_state: str) -> bool:
    """
    Conservative airtightness check: returns True ONLY for solid blocks that physically block player movement.
    Any air, fluid, sign, button, carpet, rail, or openable door/trapdoor is treated as permeable during leak BFS!
    """
    bid = base_block_id(block_state)
    if is_air_or_passable(block_state):
        return False
    if bid in ("minecraft:water", "minecraft:lava", "minecraft:powder_snow", "minecraft:cobweb"):
        return False
    if bid.endswith(("_door", "_trapdoor", "_fence_gate")):
        return False
    return True


def is_walkable_support(block_state: str) -> bool:
    """Returns True if a player or monster can stand on top of `block_state`."""
    bid = base_block_id(block_state)
    if not is_solid_hull_blocker(block_state):
        return False
    if bid in ("minecraft:end_gateway", "minecraft:end_portal", "minecraft:nether_portal"):
        return False
    if (
        bid.endswith(("_fence", "_wall", "_pane"))
        or bid in ("minecraft:iron_bars", "minecraft:chain", "minecraft:pointed_dripstone", "minecraft:end_rod", "minecraft:lightning_rod")
    ):
        return False
    if "_slab" in bid and "type=bottom" in block_state:
        return False
    return True


def is_stair_or_bottom_slab(block_state: str) -> bool:
    bid = base_block_id(block_state)
    if "_stairs" in bid and "half=top" not in block_state:
        return True
    if "_slab" in bid and "type=bottom" in block_state:
        return True
    return False


@dataclass
class ValidationReport:
    interior_air_volume: int
    walkable_cells: int
    north_fast_out_steps: int
    north_slow_back_steps: int
    east_fast_out_steps: int
    east_slow_back_steps: int
    rich_ore_count: int
    side_ore_count: int
    max_headroom: int = 0
    median_headroom: int = 0
    min_ore_solid_faces: int = 0
    cover_adjacent_ratio: float = 0.0
    central_sightline_ratio: float = 1.0


def validate_map(grid: VoxelGrid, spec: MapSpec) -> ValidationReport:
    """
    Runs all mandatory architectural, anti-mushroom, anti-Thunder-Wall ceiling height,
    ore-vein embedding (>=3 faces + unobstructed raycast reach), illumination, cover density,
    100%-enclosure, and tactical topology checks.
    Raises `MapValidationError` / `EnclosureLeakError` with exact coordinates on any violation.
    """
    # 0. Anti-mushroom-cave hard guardrail
    used_base = {base_block_id(b) for b in grid.used_blocks()}
    banned_hits = sorted(used_base & FORBIDDEN_MUSHROOM_BLOCKS)
    if banned_hits:
        raise MapValidationError(
            f"Map '{spec.slug}' contains forbidden mushroom-cave theme blocks: {banned_hits}"
        )

    # 1. Verify ore count & placements
    rich_ores = [o for o in spec.ore_nodes if o.kind == "rich"]
    side_ores = [o for o in spec.ore_nodes if o.kind == "side"]
    if len(rich_ores) < 12 or len(side_ores) < 10:
        raise MapValidationError(
            f"Map '{spec.slug}' has insufficient ore nodes (rich={len(rich_ores)}, side={len(side_ores)}; expected >=12 rich & >=10 side)"
        )

    gate_boxes: list[AABB] = [g.barrier_box for g in spec.gates]
    floor_gate_boxes: list[AABB] = [
        fb
        for g in spec.gates
        for fb in (([g.barrier_box] if g.gate_kind == "floor" else []) + list(g.linked_floor_boxes))
    ]
    safe_boxes: list[AABB] = list(spec.north_base.safe_boxes) + list(spec.east_base.safe_boxes)

    def in_any_gate(x: int, y: int, z: int) -> bool:
        return any(gb.contains(x, y, z) for gb in gate_boxes)

    def in_floor_gate(x: int, y: int, z: int) -> bool:
        return any(fb.contains(x, y, z) for fb in floor_gate_boxes)

    def in_team_base(x: int, y: int, z: int) -> bool:
        return any(sb.contains(x, y, z) for sb in safe_boxes)

    def cell_permeable_when_gates_open(x: int, y: int, z: int) -> bool:
        if in_any_gate(x, y, z):
            return True
        return not is_solid_hull_blocker(grid.get(x, y, z))

    # 2. Collect all interior playable seeds
    seeds: list[tuple[str, tuple[int, int, int]]] = [
        ("north_spawn", spec.north_base.spawn_block),
        ("east_spawn", spec.east_base.spawn_block),
        ("north_smith", spec.north_base.smith_block),
        ("north_shop", spec.north_base.shop_block),
        ("east_smith", spec.east_base.smith_block),
        ("east_shop", spec.east_base.shop_block),
        ("tide_p0_spawn", spec.tide.portal_0.spawn_pos),
        ("tide_p0_exit", spec.tide.portal_0.exit_pos),
        ("tide_p1_spawn", spec.tide.portal_1.spawn_pos),
        ("tide_p1_exit", spec.tide.portal_1.exit_pos),
    ]
    for label, (sx, sy, sz) in seeds:
        if not grid.in_bounds(sx, sy, sz):
            raise MapValidationError(f"Seed {label} {sx,sy,sz} is outside ArenaBounds {grid.bounds}")
        if not cell_permeable_when_gates_open(sx, sy, sz) or not cell_permeable_when_gates_open(sx, sy + 1, sz):
            raise MapValidationError(
                f"Seed {label} at ({sx},{sy},{sz}) does not have 2-block head clearance "
                f"(feet={grid.get(sx,sy,sz)}, head={grid.get(sx,sy+1,sz)})"
            )
        below = grid.get(sx, sy - 1, sz)
        if not (is_walkable_support(below) or is_stair_or_bottom_slab(below)):
            raise MapValidationError(
                f"Seed {label} at ({sx},{sy},{sz}) has non-walkable floor support below: {below}"
            )

    # Verify anvil proximity to smith villager
    for base in (spec.north_base, spec.east_base):
        ax, ay, az = base.anvil_block
        vx, vy, vz = base.smith_block
        ablk = base_block_id(grid.get(ax, ay, az))
        if ablk not in ("minecraft:anvil", "minecraft:chipped_anvil", "minecraft:damaged_anvil"):
            raise MapValidationError(f"{base.wing} anvil_block ({ax},{ay},{az}) is {ablk}, expected anvil")
        horiz_sq = (ax - vx) ** 2 + (az - vz) ** 2
        if abs(ay - vy) > 1 or horiz_sq == 0 or horiz_sq > 5:
            raise MapValidationError(
                f"{base.wing} anvil ({ax},{ay},{az}) and smith ({vx},{vy},{vz}) distance out of AnvilInteraction range (horiz_sq={horiz_sq})"
            )
        scx, scy, scz = base.screen_wall.anchor_block
        if base_block_id(grid.get(scx, scy, scz)) != "minecraft:black_concrete":
            raise MapValidationError(
                f"{base.wing} screen_wall.anchor_block ({scx},{scy},{scz}) must be minecraft:black_concrete, got {grid.get(scx,scy,scz)}"
            )

    # 3. 100% PHYSICAL ENCLOSURE 3D FLOOD-FILL (Zero Wind-Charge Out-of-Bounds Escape!)
    b = grid.bounds
    sx_len, sy_len, sz_len = grid.sx, grid.sy, grid.sz
    visited = bytearray(sx_len * sy_len * sz_len)
    parent: dict[int, int] = {}

    def flat_idx(x: int, y: int, z: int) -> int:
        return (y - b.y1) * (sz_len * sx_len) + (z - b.z1) * sx_len + (x - b.x1)

    def unflat(idx: int) -> tuple[int, int, int]:
        rem = idx
        y_off, rem = divmod(rem, sz_len * sx_len)
        z_off, x_off = divmod(rem, sx_len)
        return (b.x1 + x_off, b.y1 + y_off, b.z1 + z_off)

    q: deque[tuple[int, int, int]] = deque()
    for _, pos in seeds:
        fi = flat_idx(*pos)
        if not visited[fi]:
            visited[fi] = 1
            parent[fi] = -1
            q.append(pos)

    interior_count = 0
    DIRS6 = ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1))

    while q:
        cx, cy, cz = q.popleft()
        interior_count += 1
        if cx == b.x1 or cx == b.x2 or cy == b.y1 or cy == b.y2 or cz == b.z1 or cz == b.z2:
            trace = []
            cur = flat_idx(cx, cy, cz)
            while cur != -1 and len(trace) < 25:
                trace.append(unflat(cur))
                cur = parent.get(cur, -1)
            trace.reverse()
            raise EnclosureLeakError(
                f"OUT-OF-BOUNDS HULL LEAK DETECTED in '{spec.slug}' at boundary ({cx},{cy},{cz})! "
                f"Players could wind-charge or fall outside the arena. Sample trace: {trace[:8]} ... {trace[-5:]}"
            )
        cfi = flat_idx(cx, cy, cz)
        for dx, dy, dz in DIRS6:
            nx, ny, nz = cx + dx, cy + dy, cz + dz
            if not (b.x1 <= nx <= b.x2 and b.y1 <= ny <= b.y2 and b.z1 <= nz <= b.z2):
                continue
            nfi = flat_idx(nx, ny, nz)
            if visited[nfi]:
                continue
            if cell_permeable_when_gates_open(nx, ny, nz):
                visited[nfi] = 1
                parent[nfi] = cfi
                q.append((nx, ny, nz))

    # 4. Build Player Walkable Navigation Graph + Collect Light Blocks
    walkable_set: set[tuple[int, int, int]] = set()
    light_positions: list[tuple[int, int, int]] = []
    for y in range(b.y1, b.y2 + 1):
        for z in range(b.z1, b.z2 + 1):
            for x in range(b.x1, b.x2 + 1):
                blk_here = grid.get(x, y, z)
                if is_light_block(blk_here):
                    light_positions.append((x, y, z))
                if not (b.x1 < x < b.x2 and b.y1 < y < b.y2 and b.z1 < z < b.z2):
                    continue
                if not visited[flat_idx(x, y, z)]:
                    continue
                if not cell_permeable_when_gates_open(x, y, z) or not cell_permeable_when_gates_open(x, y + 1, z):
                    continue
                below = grid.get(x, y - 1, z)
                if in_floor_gate(x, y - 1, z) or (
                    not in_any_gate(x, y - 1, z) and (is_walkable_support(below) or is_stair_or_bottom_slab(below))
                ):
                    walkable_set.add((x, y, z))

    if not walkable_set:
        raise MapValidationError(f"Map '{spec.slug}' has zero walkable cells!")

    # 5. HARD ARCHITECTURAL REDLINE A: NO "THUNDER GREAT WALLS" / HIGH DARK CEILINGS!
    headrooms: list[int] = []
    worst_hr = (0, (0, 0, 0))
    for (wx, wy, wz) in walkable_set:
        h = 0
        while wy + h <= b.y2 and cell_permeable_when_gates_open(wx, wy + h, wz):
            h += 1
        headrooms.append(h)
        if h > worst_hr[0]:
            worst_hr = (h, (wx, wy, wz))

    headrooms.sort()
    max_hr = worst_hr[0]
    med_hr = headrooms[len(headrooms) // 2]
    p90_hr = headrooms[int(len(headrooms) * 0.90)]
    compact_ratio = sum(1 for h in headrooms if h <= 7) / float(len(headrooms))

    if max_hr > MAX_ALLOWED_WALKABLE_HEADROOM:
        raise MapValidationError(
            f"ANTI-THUNDER-WALL VIOLATION in '{spec.slug}': walkable cell {worst_hr[1]} has ceiling net height "
            f"{max_hr} blocks (hard limit <= {MAX_ALLOWED_WALKABLE_HEADROOM} blocks; central hall must stay <= 10..14)!"
        )
    if p90_hr > MAX_P90_WALKABLE_HEADROOM or compact_ratio < MIN_COMPACT_HEADROOM_RATIO:
        raise MapValidationError(
            f"CEILING PROFILE VIOLATION in '{spec.slug}': p90_headroom={p90_hr} (limit <= {MAX_P90_WALKABLE_HEADROOM}), "
            f"compact_tunnel_ratio(<=7)={compact_ratio:.1%} (limit >= {MIN_COMPACT_HEADROOM_RATIO:.0%})!"
        )

    # 6. HARD ARCHITECTURAL REDLINE B: TACTICAL COVER DENSITY, ANTI-STRAIGHT-CORRIDOR & LIGHTING
    arena_walkable = [w for w in walkable_set if not in_team_base(*w)]
    if arena_walkable:
        cover_hits = 0
        straight_runs: list[int] = []
        for (wx, wy, wz) in arena_walkable:
            if any(
                not cell_permeable_when_gates_open(wx + dx, wy, wz + dz)
                or not cell_permeable_when_gates_open(wx + dx, wy + 1, wz + dz)
                or (wx + dx, wy + 1, wz + dz) in walkable_set
                or (wx + dx, wy - 1, wz + dz) in walkable_set
                for dx, dz in ((1, 0), (-1, 0), (0, 1), (0, -1))
            ):
                cover_hits += 1
            # Measure unbroken flat walkable sightline along X and Z
            rx = 1
            for sgn in (1, -1):
                k = 1
                while (wx + sgn * k, wy, wz) in walkable_set:
                    rx += 1
                    k += 1
            rz = 1
            for sgn in (1, -1):
                k = 1
                while (wx, wy, wz + sgn * k) in walkable_set:
                    rz += 1
                    k += 1
            straight_runs.append(max(rx, rz))

        cover_ratio = cover_hits / float(len(arena_walkable))
        straight_runs.sort()
        p95_run = straight_runs[int(len(straight_runs) * 0.95)]
        if cover_ratio < MIN_COVER_ADJACENT_RATIO:
            raise MapValidationError(
                f"LOW COVER DENSITY in '{spec.slug}': only {cover_ratio:.1%} of arena walkable cells border cover/walls "
                f"(required >= {MIN_COVER_ADJACENT_RATIO:.0%})!"
            )
        if p95_run > MAX_STRAIGHT_RUN_P95:
            raise MapValidationError(
                f"STRAIGHT CORRIDOR VIOLATION in '{spec.slug}': 95th-percentile unbroken straight walkable line is "
                f"{p95_run} blocks (limit <= {MAX_STRAIGHT_RUN_P95}; add dogleg bends, baffles, pillars, or elevation steps)!"
            )
    else:
        cover_ratio = 1.0

    # 6b. HARD ARCHITECTURAL REDLINE B2 (reactor v2+): OPEN CENTRAL SIGHTLINE (>=55%) & ZERO CHAT SPAM
    central_sightline_ratio = 1.0
    if spec.slug == "reactor":
        if spec.midground_hook:
            all_hcmds = list(spec.midground_hook.tick_cmds)
            for flines in spec.midground_hook.extra_functions.values():
                all_hcmds.extend(flines)
            for cmd in all_hcmds:
                if "tellraw " in cmd:
                    raise MapValidationError(
                        f"CHAT SPAM VIOLATION in '{spec.slug}': periodic midground hazard must NOT broadcast tellraw! Found: {cmd[:100]}"
                    )
        # Measure eye-level sightline openness across lower central slag pit (R = 5.5..20.5, wy <= 71)
        cx_c, cz_c = 64.0, 64.0
        pit_pts = [
            (wx, wy, wz)
            for (wx, wy, wz) in walkable_set
            if wy <= 71 and 5.5 <= math.hypot(wx + 0.5 - cx_c, wz + 0.5 - cz_c) <= 20.5
        ]
        # Deterministic subsample (~60 well-spaced pit points)
        pit_pts.sort()
        stride = max(1, len(pit_pts) // 60)
        sample_pts = pit_pts[::stride]
        rays_tested = 0
        rays_clear = 0
        for i in range(len(sample_pts)):
            x1, y1, z1 = sample_pts[i]
            for j in range(i + 1, len(sample_pts)):
                x2, y2, z2 = sample_pts[j]
                dist_xz = math.hypot(x2 - x1, z2 - z1)
                if not (8.0 <= dist_xz <= 26.0):
                    continue
                # Exclude rays whose straight chord intersects the central R<=5.3 reactor core cylinder
                dx_r, dz_r = x2 - x1, z2 - z1
                t_cl = max(0.0, min(1.0, ((cx_c - (x1 + 0.5)) * dx_r + (cz_c - (z1 + 0.5)) * dz_r) / (dx_r * dx_r + dz_r * dz_r)))
                closest_r = math.hypot((x1 + 0.5 + t_cl * dx_r) - cx_c, (z1 + 0.5 + t_cl * dz_r) - cz_c)
                if closest_r <= 5.5:
                    continue
                rays_tested += 1
                ey1, ey2 = y1 + 1.62, y2 + 1.62
                steps = max(8, int(dist_xz * 2))
                clear = True
                for s in range(1, steps):
                    u = s / float(steps)
                    rx = int(math.floor(x1 + 0.5 + dx_r * u))
                    ry = int(math.floor(ey1 + (ey2 - ey1) * u))
                    rz = int(math.floor(z1 + 0.5 + dz_r * u))
                    b_id = base_block_id(grid.get(rx, ry, rz))
                    if is_solid_hull_blocker(grid.get(rx, ry, rz)) and b_id not in (
                        "minecraft:waxed_copper_grate", "minecraft:waxed_oxidized_copper_grate",
                        "minecraft:iron_bars", "minecraft:glass", "minecraft:orange_stained_glass",
                    ):
                        clear = False
                        break
                if clear:
                    rays_clear += 1
        if rays_tested > 0:
            central_sightline_ratio = rays_clear / float(rays_tested)
            if central_sightline_ratio < 0.55:
                raise MapValidationError(
                    f"POOR CENTRAL SIGHTLINE in '{spec.slug}': eye-level openness across central pit is "
                    f"{central_sightline_ratio:.1%} ({rays_clear}/{rays_tested} rays), required >= 55%!"
                )

    # Verify uniform lighting coverage (no pitch-black zones!)
    if not light_positions:
        raise MapValidationError(f"Map '{spec.slug}' contains ZERO light-emitting blocks!")
    # Bucket lights by 8x8x8 spatial hash for instant nearest-light query
    light_buckets: dict[tuple[int, int, int], list[tuple[int, int, int]]] = {}
    for lx, ly, lz in light_positions:
        light_buckets.setdefault((lx >> 3, ly >> 3, lz >> 3), []).append((lx, ly, lz))

    max_light_d2 = MAX_LIGHT_DISTANCE * MAX_LIGHT_DISTANCE
    for (wx, wy, wz) in walkable_set:
        bx_k, by_k, bz_k = wx >> 3, (wy + 1) >> 3, wz >> 3
        lit_ok = False
        for dbx in (-2, -1, 0, 1, 2):
            for dby in (-2, -1, 0, 1, 2):
                for dbz in (-2, -1, 0, 1, 2):
                    for lx, ly, lz in light_buckets.get((bx_k + dbx, by_k + dby, bz_k + dbz), ()):
                        if (lx - wx) ** 2 + (ly - (wy + 1)) ** 2 + (lz - wz) ** 2 <= max_light_d2:
                            lit_ok = True
                            break
                    if lit_ok:
                        break
                if lit_ok:
                    break
            if lit_ok:
                break
        if not lit_ok:
            raise MapValidationError(
                f"DARK ZONE DETECTED in '{spec.slug}' at walkable cell ({wx},{wy},{wz}): "
                f"no light block within {MAX_LIGHT_DISTANCE} blocks!"
            )

    # 7. Player Navigation BFS
    def player_neighbors(x: int, y: int, z: int, closed_gates: bool = False):
        for dx, dz in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            nx, nz = x + dx, z + dz
            if closed_gates and any(gb.contains(nx, y, nz) or gb.contains(nx, y + 1, nz) for gb in gate_boxes):
                continue
            stepped_flat = False
            if (nx, y, nz) in walkable_set:
                yield (nx, y, nz)
                stepped_flat = True
            elif (
                (nx, y + 1, nz) in walkable_set
                and cell_permeable_when_gates_open(x, y + 2, z)
                and not (closed_gates and any(gb.contains(nx, y + 1, nz) or gb.contains(nx, y + 2, nz) for gb in gate_boxes))
            ):
                yield (nx, y + 1, nz)
                stepped_flat = True
            # Also yield vertical drop when stepping off a ledge OR through an openable horizontal floor-gate!
            if (not stepped_flat or (not closed_gates and in_floor_gate(nx, y - 1, nz))):
                if cell_permeable_when_gates_open(nx, y, nz) and cell_permeable_when_gates_open(nx, y + 1, nz):
                    for drop in range(1, 11):
                        dy_y = y - drop
                        if dy_y <= b.y1:
                            break
                        if closed_gates and any(gb.contains(nx, dy_y, nz) and not in_floor_gate(nx, dy_y, nz) for gb in gate_boxes):
                            break
                        if (nx, dy_y, nz) in walkable_set and not in_floor_gate(nx, dy_y - 1, nz):
                            yield (nx, dy_y, nz)
                            break
                        if not cell_permeable_when_gates_open(nx, dy_y, nz):
                            break

    def bfs_distances(starts: list[tuple[int, int, int]], closed_gates: bool = False) -> dict[tuple[int, int, int], int]:
        dist: dict[tuple[int, int, int], int] = {}
        dq: deque[tuple[int, int, int]] = deque()
        for s in starts:
            if s in walkable_set and s not in dist:
                dist[s] = 0
                dq.append(s)
        while dq:
            u = dq.popleft()
            du = dist[u]
            for v in player_neighbors(*u, closed_gates=closed_gates):
                if v not in dist:
                    dist[v] = du + 1
                    dq.append(v)
        return dist

    d_from_north = bfs_distances([spec.north_base.spawn_block], closed_gates=False)
    d_from_east = bfs_distances([spec.east_base.spawn_block], closed_gates=False)

    if spec.east_base.spawn_block not in d_from_north or spec.north_base.spawn_block not in d_from_east:
        raise MapValidationError(
            f"North spawn {spec.north_base.spawn_block} and East spawn {spec.east_base.spawn_block} are not mutually reachable when gates are open!"
        )

    # 8. HARD ARCHITECTURAL REDLINE C: ORE EMBEDDING (>=3 SOLID FACES) + UNOBSTRUCTED RAYCAST MINING REACH!
    def clear_mining_ray(wx: int, wy: int, wz: int, ox: int, oy: int, oz: int, fdx: int, fdy: int, fdz: int) -> bool:
        ex, ey, ez = wx + 0.5, wy + 1.62, wz + 0.5
        tx = ox + 0.5 + 0.52 * fdx
        ty = oy + 0.5 + 0.52 * fdy
        tz = oz + 0.5 + 0.52 * fdz
        dist_sq = (ex - (ox + 0.5)) ** 2 + (ey - (oy + 0.5)) ** 2 + (ez - (oz + 0.5)) ** 2
        if dist_sq > 10.8:  # <= 3.28 blocks from eye to ore center (well inside 4.5 block Adventure reach)
            return False
        # Face normal must point generally toward player's eye
        if fdx * (ex - (ox + 0.5)) + fdy * (ey - (oy + 0.5)) + fdz * (ez - (oz + 0.5)) < -0.05:
            return False
        steps = 14
        for i in range(steps + 1):
            u = i / float(steps)
            px = int(math.floor(ex + (tx - ex) * u))
            py = int(math.floor(ey + (ty - ey) * u))
            pz = int(math.floor(ez + (tz - ez) * u))
            if (px, py, pz) == (ox, oy, oz):
                continue
            if not cell_permeable_when_gates_open(px, py, pz):
                return False
        return True

    rich_mining_spots: list[tuple[int, int, int]] = []
    seen_ore_pos: set[tuple[int, int, int]] = set()
    min_ore_solid = 6

    for idx, ore in enumerate(spec.ore_nodes):
        ox, oy, oz = ore.pos
        if not grid.in_bounds(ox, oy, oz):
            raise MapValidationError(f"Ore #{idx} ({ore.kind}) at {ore.pos} is out of bounds")
        if ore.pos in seen_ore_pos:
            raise MapValidationError(f"Duplicate OreNode position at {ore.pos}")
        seen_ore_pos.add(ore.pos)

        ore_blk = base_block_id(grid.get(ox, oy, oz))
        if ore_blk not in MINEABLE_ORE_BLOCKS:
            raise MapValidationError(
                f"Ore #{idx} ({ore.kind}) at {ore.pos} must hold an initial mineable deepslate ore block in VoxelGrid, got '{grid.get(ox,oy,oz)}'"
            )

        solid_faces = 0
        exposed_dirs: list[tuple[int, int, int]] = []
        for dx, dy, dz in DIRS6:
            nx, ny, nz = ox + dx, oy + dy, oz + dz
            if not in_any_gate(nx, ny, nz) and is_solid_hull_blocker(grid.get(nx, ny, nz)):
                solid_faces += 1
            elif cell_permeable_when_gates_open(nx, ny, nz):
                exposed_dirs.append((dx, dy, dz))

        min_ore_solid = min(min_ore_solid, solid_faces)
        if solid_faces < MIN_ORE_SOLID_FACES:
            raise MapValidationError(
                f"FLAT-GROUND BARE ORE VIOLATION in '{spec.slug}': Ore #{idx} ({ore.kind}) at {ore.pos} only touches "
                f"{solid_faces}/6 solid host-rock neighbors (MUST be >= {MIN_ORE_SOLID_FACES} faces embedded in rock wall/pillar/vein)!"
            )
        if solid_faces > MAX_ORE_SOLID_FACES or not exposed_dirs:
            raise MapValidationError(
                f"BURIED ORE VIOLATION in '{spec.slug}': Ore #{idx} ({ore.kind}) at {ore.pos} has {solid_faces}/6 solid neighbors "
                f"and 0 exposed faces for players to mine!"
            )

        near_walk: list[tuple[int, int, int]] = []
        for wx in range(ox - 2, ox + 3):
            for wy in range(oy - 3, oy + 3):
                for wz in range(oz - 2, oz + 3):
                    w = (wx, wy, wz)
                    if w not in walkable_set or w not in d_from_north or w not in d_from_east:
                        continue
                    if any(clear_mining_ray(wx, wy, wz, ox, oy, oz, fdx, fdy, fdz) for fdx, fdy, fdz in exposed_dirs):
                        near_walk.append(w)

        if not near_walk:
            raise MapValidationError(
                f"UNMINEABLE EMBEDDED ORE in '{spec.slug}': Ore #{idx} ({ore.kind}) at {ore.pos} (exposed={exposed_dirs}) "
                f"has NO unobstructed reachable mining foothold within 3.25 blocks from both bases!"
            )
        if ore.kind == "rich":
            rich_mining_spots.extend(near_walk)

    # 9. Verify Fast-Out vs Slow-Back distances & 180-deg symmetry
    d_from_rich = bfs_distances(list(set(rich_mining_spots)), closed_gates=False)
    n_out = min(d_from_north[w] for w in rich_mining_spots)
    n_back = d_from_rich.get(spec.north_base.spawn_block, 999999)
    e_out = min(d_from_east[w] for w in rich_mining_spots)
    e_back = d_from_rich.get(spec.east_base.spawn_block, 999999)

    if n_back >= 999999 or e_back >= 999999:
        raise MapValidationError(
            f"Players cannot return from Rich Ore Zone back to base (n_back={n_back}, e_back={e_back})!"
        )
    if n_out + 8 > n_back or e_out + 8 > e_back:
        raise MapValidationError(
            f"FAST-OUT / SLOW-BACK ASYMMETRY VIOLATION in '{spec.slug}': "
            f"North(out={n_out}, back={n_back}), East(out={e_out}, back={e_back}) — outbound chute must be >=8 steps faster than uphill return!"
        )
    if abs(n_out - e_out) > 2 or abs(n_back - e_back) > 2:
        raise MapValidationError(
            f"COMPETITIVE SYMMETRY VIOLATION in '{spec.slug}': "
            f"North(out={n_out}, back={n_back}) vs East(out={e_out}, back={e_back}) differs by >2 steps!"
        )

    # 10. Verify monster-tide portals are reachable
    for pname, p in (("portal_0", spec.tide.portal_0), ("portal_1", spec.tide.portal_1)):
        if p.spawn_pos not in walkable_set or p.exit_pos not in walkable_set:
            raise MapValidationError(f"Tide {pname} spawn={p.spawn_pos} or exit={p.exit_pos} is not on a walkable cell")
        dp = bfs_distances([p.spawn_pos], closed_gates=False)
        if p.exit_pos not in dp:
            raise MapValidationError(f"Tide {pname} spawn {p.spawn_pos} cannot reach exit {p.exit_pos} even with all gates open!")

    return ValidationReport(
        interior_air_volume=interior_count,
        walkable_cells=len(walkable_set),
        north_fast_out_steps=n_out,
        north_slow_back_steps=n_back,
        east_fast_out_steps=e_out,
        east_slow_back_steps=e_back,
        rich_ore_count=len(rich_ores),
        side_ore_count=len(side_ores),
        max_headroom=max_hr,
        median_headroom=med_hr,
        min_ore_solid_faces=min_ore_solid,
        cover_adjacent_ratio=round(cover_ratio, 4),
        central_sightline_ratio=round(central_sightline_ratio, 4),
    )
