"""
3D Voxel Grid, Anti-Matchbox Parametric Sci-Fi Architectural Prefabs, and 3D Greedy Box Mesher.
"""
from __future__ import annotations
from array import array
from typing import Iterable, Optional
from .schema import (
    AABB,
    ArenaBounds,
    BaseStationSpec,
    Cardinal,
    GatePanelSpec,
    GateSpec,
    LEGACY_ENVELOPE,
    ScreenWallSpec,
)

AIR = "minecraft:air"
MAX_FILL_VOLUME = 32768


class VoxelGrid:
    """
    Memory-efficient 3D palette-indexed voxel grid over `bounds: ArenaBounds`.
    Coordinates are world-space integers (x, y, z).
    """

    def __init__(self, bounds: ArenaBounds, default_block: str = AIR):
        self.bounds = bounds
        self.sx = bounds.x2 - bounds.x1 + 1
        self.sy = bounds.y2 - bounds.y1 + 1
        self.sz = bounds.z2 - bounds.z1 + 1
        self.stride_y = self.sz * self.sx
        self.stride_z = self.sx
        self._palette: list[str] = [AIR]
        self._pal_map: dict[str, int] = {AIR: 0}
        init_id = self.intern(default_block)
        total = self.sx * self.sy * self.sz
        self._data = array("H", [init_id]) * total

    def intern(self, block_state: str) -> int:
        bid = self._pal_map.get(block_state)
        if bid is None:
            bid = len(self._palette)
            if bid >= 65535:
                raise OverflowError("Block palette exceeded 65535 unique states")
            self._palette.append(block_state)
            self._pal_map[block_state] = bid
        return bid

    def block_name(self, bid: int) -> str:
        return self._palette[bid]

    def in_bounds(self, x: int, y: int, z: int) -> bool:
        b = self.bounds
        return b.x1 <= x <= b.x2 and b.y1 <= y <= b.y2 and b.z1 <= z <= b.z2

    def _idx(self, x: int, y: int, z: int) -> int:
        b = self.bounds
        return (y - b.y1) * self.stride_y + (z - b.z1) * self.stride_z + (x - b.x1)

    def get(self, x: int, y: int, z: int) -> str:
        if not self.in_bounds(x, y, z):
            return AIR
        return self._palette[self._data[self._idx(x, y, z)]]

    def get_id(self, x: int, y: int, z: int) -> int:
        if not self.in_bounds(x, y, z):
            return 0
        return self._data[self._idx(x, y, z)]

    def set(self, x: int, y: int, z: int, block_state: str) -> None:
        if not self.in_bounds(x, y, z):
            raise IndexError(f"Block ({x},{y},{z}) outside ArenaBounds {self.bounds}")
        self._data[self._idx(x, y, z)] = self.intern(block_state)

    def fill(self, x1: int, y1: int, z1: int, x2: int, y2: int, z2: int, block_state: str, only_if: Optional[str] = None) -> None:
        if x1 > x2:
            x1, x2 = x2, x1
        if y1 > y2:
            y1, y2 = y2, y1
        if z1 > z2:
            z1, z2 = z2, z1
        b = self.bounds
        if x1 < b.x1 or x2 > b.x2 or y1 < b.y1 or y2 > b.y2 or z1 < b.z1 or z2 > b.z2:
            raise IndexError(f"Fill ({x1},{y1},{z1})..({x2},{y2},{z2}) outside {b}")
        bid = self.intern(block_state)
        filter_id = self.intern(only_if) if only_if is not None else None
        data = self._data
        nx = x2 - x1 + 1
        row_fill = array("H", [bid]) * nx
        for y in range(y1, y2 + 1):
            y_off = (y - b.y1) * self.stride_y
            for z in range(z1, z2 + 1):
                start = y_off + (z - b.z1) * self.stride_z + (x1 - b.x1)
                if filter_id is None:
                    data[start : start + nx] = row_fill
                else:
                    for off in range(start, start + nx):
                        if data[off] == filter_id:
                            data[off] = bid

    def fill_box(self, box: AABB, block_state: str, only_if: Optional[str] = None) -> None:
        self.fill(box.x1, box.y1, box.z1, box.x2, box.y2, box.z2, block_state, only_if=only_if)

    def fill_hollow(self, x1: int, y1: int, z1: int, x2: int, y2: int, z2: int, shell_block: str, interior_block: str = AIR) -> None:
        if x1 > x2:
            x1, x2 = x2, x1
        if y1 > y2:
            y1, y2 = y2, y1
        if z1 > z2:
            z1, z2 = z2, z1
        self.fill(x1, y1, z1, x2, y2, z2, shell_block)
        if x2 - x1 >= 2 and y2 - y1 >= 2 and z2 - z1 >= 2:
            self.fill(x1 + 1, y1 + 1, z1 + 1, x2 - 1, y2 - 1, z2 - 1, interior_block)

    def fill_cylinder(self, cx: float, cz: float, y1: int, y2: int, radius: float, block_state: str, inner_radius: float = 0.0) -> None:
        """Fills a solid or annular vertical cylinder centered at (cx, cz)."""
        if y1 > y2:
            y1, y2 = y2, y1
        r2 = radius * radius
        ir2 = inner_radius * inner_radius
        ix1 = max(self.bounds.x1, int(cx - radius - 1))
        ix2 = min(self.bounds.x2, int(cx + radius + 1))
        iz1 = max(self.bounds.z1, int(cz - radius - 1))
        iz2 = min(self.bounds.z2, int(cz + radius + 1))
        bid = self.intern(block_state)
        for z in range(iz1, iz2 + 1):
            dz2 = (z + 0.5 - cz) ** 2
            for x in range(ix1, ix2 + 1):
                d2 = (x + 0.5 - cx) ** 2 + dz2
                if ir2 <= d2 <= r2:
                    for y in range(y1, y2 + 1):
                        self._data[self._idx(x, y, z)] = bid

    def used_blocks(self) -> set[str]:
        present_ids = set(self._data)
        return {self._palette[i] for i in present_ids}

    def compile_to_commands(self, include_legacy_air_scrub: bool = True) -> list[tuple[str, int]]:
        """
        3D Greedy Box Mesher: decomposes the entire VoxelGrid into minimal Minecraft `fill` / `setblock`
        commands (each <= 32,768 blocks), returning `[(command_str, block_count), ...]`.
        """
        sx, sy, sz = self.sx, self.sy, self.sz
        bx1, by1, bz1 = self.bounds.x1, self.bounds.y1, self.bounds.z1
        data = self._data
        visited = bytearray(sx * sy * sz)
        cmds: list[tuple[str, int]] = []

        # If legacy [0..127, 32..111, 0..127] extends outside our bounds, scrub non-overlapping slabs first
        if include_legacy_air_scrub:
            cmds.extend(_compute_difference_air_fills(LEGACY_ENVELOPE, self.bounds.to_aabb()))

        stride_y = self.stride_y
        stride_z = self.stride_z

        for y in range(sy):
            y_base = y * stride_y
            for z in range(sz):
                z_base = y_base + z * stride_z
                x = 0
                while x < sx:
                    idx = z_base + x
                    if visited[idx]:
                        x += 1
                        continue
                    bid = data[idx]

                    # 1. Expand along +X
                    max_dx = 1
                    while x + max_dx < sx and max_dx < 32:
                        idx2 = z_base + x + max_dx
                        if visited[idx2] or data[idx2] != bid:
                            break
                        max_dx += 1

                    # 2. Expand along +Z while keeping volume <= MAX_FILL_VOLUME
                    max_dz = 1
                    z_limit = min(sz - z, MAX_FILL_VOLUME // max_dx)
                    while max_dz < z_limit:
                        row_start = y_base + (z + max_dz) * stride_z + x
                        ok = True
                        for ox in range(max_dx):
                            if visited[row_start + ox] or data[row_start + ox] != bid:
                                ok = False
                                break
                        if not ok:
                            break
                        max_dz += 1

                    # 3. Expand along +Y while keeping volume <= MAX_FILL_VOLUME
                    max_dy = 1
                    y_limit = min(sy - y, MAX_FILL_VOLUME // (max_dx * max_dz))
                    while max_dy < y_limit:
                        plane_y = (y + max_dy) * stride_y
                        ok = True
                        for oz in range(max_dz):
                            row_start = plane_y + (z + oz) * stride_z + x
                            for ox in range(max_dx):
                                if visited[row_start + ox] or data[row_start + ox] != bid:
                                    ok = False
                                    break
                            if not ok:
                                break
                        if not ok:
                            break
                        max_dy += 1

                    # Mark visited
                    ones = b"\x01" * max_dx
                    for oy in range(max_dy):
                        py = (y + oy) * stride_y
                        for oz in range(max_dz):
                            rs = py + (z + oz) * stride_z + x
                            visited[rs : rs + max_dx] = ones

                    wx1, wy1, wz1 = bx1 + x, by1 + y, bz1 + z
                    wx2, wy2, wz2 = wx1 + max_dx - 1, wy1 + max_dy - 1, wz1 + max_dz - 1
                    bname = self._palette[bid]
                    vol = max_dx * max_dy * max_dz
                    if vol == 1:
                        cmds.append((f"setblock {wx1} {wy1} {wz1} {bname}", 1))
                    else:
                        cmds.append((f"fill {wx1} {wy1} {wz1} {wx2} {wy2} {wz2} {bname}", vol))
                    x += max_dx

        return cmds

    def compile_to_parts(
        self,
        max_cmds_per_part: int = 38,
        max_blocks_per_part: int = 16384,
        include_legacy_air_scrub: bool = True,
    ) -> list[list[str]]:
        """
        Chunks greedy-meshed commands into `arena/part/0..P-1.mcfunction` slices compatible with
        MineTide's progressive 20-TPS arena builder (`mtengine:build_next` & `mtgame:arena/step`).
        """
        cmds = self.compile_to_commands(include_legacy_air_scrub=include_legacy_air_scrub)
        parts: list[list[str]] = []
        cur: list[str] = []
        cur_vol = 0
        for cmd, vol in cmds:
            if cur and (len(cur) >= max_cmds_per_part or cur_vol + vol > max_blocks_per_part):
                parts.append(cur)
                cur = []
                cur_vol = 0
            cur.append(cmd)
            cur_vol += vol
        if cur:
            parts.append(cur)
        return parts


def split_box_max_volume(box: AABB, block_state: str = AIR) -> list[tuple[str, int]]:
    """Splits an arbitrary AABB into <= 32,768-volume Minecraft `/fill` commands."""
    out: list[tuple[str, int]] = []
    step = 32  # 32*32*32 = 32768
    for y in range(box.y1, box.y2 + 1, step):
        y2 = min(box.y2, y + step - 1)
        for z in range(box.z1, box.z2 + 1, step):
            z2 = min(box.z2, z + step - 1)
            for x in range(box.x1, box.x2 + 1, step):
                x2 = min(box.x2, x + step - 1)
                vol = (x2 - x + 1) * (y2 - y + 1) * (z2 - z + 1)
                if vol == 1:
                    out.append((f"setblock {x} {y} {z} {block_state}", 1))
                else:
                    out.append((f"fill {x} {y} {z} {x2} {y2} {z2} {block_state}", vol))
    return out


def _compute_difference_air_fills(outer: AABB, keep: AABB) -> list[tuple[str, int]]:
    """Emits `/fill ... minecraft:air` commands for `outer \\ keep` so zero blocks survive outside `keep`."""
    ix1, iy1, iz1 = max(outer.x1, keep.x1), max(outer.y1, keep.y1), max(outer.z1, keep.z1)
    ix2, iy2, iz2 = min(outer.x2, keep.x2), min(outer.y2, keep.y2), min(outer.z2, keep.z2)
    if ix1 > ix2 or iy1 > iy2 or iz1 > iz2:
        return split_box_max_volume(outer, AIR)
    slabs: list[AABB] = []
    if outer.x1 < ix1:
        slabs.append(AABB(outer.x1, outer.y1, outer.z1, ix1 - 1, outer.y2, outer.z2))
    if ix2 < outer.x2:
        slabs.append(AABB(ix2 + 1, outer.y1, outer.z1, outer.x2, outer.y2, outer.z2))
    if outer.z1 < iz1:
        slabs.append(AABB(ix1, outer.y1, outer.z1, ix2, outer.y2, iz1 - 1))
    if iz2 < outer.z2:
        slabs.append(AABB(ix1, outer.y1, iz2 + 1, ix2, outer.y2, outer.z2))
    if outer.y1 < iy1:
        slabs.append(AABB(ix1, outer.y1, iz1, ix2, iy1 - 1, iz2))
    if iy2 < outer.y2:
        slabs.append(AABB(ix1, iy2 + 1, iz1, ix2, outer.y2, iz2))
    cmds: list[tuple[str, int]] = []
    for s in slabs:
        cmds.extend(split_box_max_volume(s, AIR))
    return cmds


class Prefabs:
    """
    Anti-Matchbox Parametric Sci-Fi / Heavy-Industry Architectural Prefab Library.
    Generates ribbed bulkhead walls, double-layer illuminated grating floors, overhead pipe/cable trusses,
    faction color trim bands, tactical upper catwalks, one-way fast-deployment chutes, and standardized bases.
    """

    @staticmethod
    def ribbed_corridor(
        grid: VoxelGrid,
        x1: int,
        y_floor: int,
        z1: int,
        x2: int,
        z2: int,
        axis: str,
        height: int = 6,
        wall_base: str = "minecraft:polished_tuff",
        rib_block: str = "minecraft:tuff_bricks",
        trim_block: str = "minecraft:waxed_oxidized_cut_copper",
        floor_edge: str = "minecraft:polished_deepslate",
        grate_block: str = "minecraft:waxed_copper_grate",
        sub_light: str = "minecraft:ochre_froglight",
        sub_channel: str = "minecraft:deepslate_tiles",
        ceiling_block: str = "minecraft:chiseled_tuff_bricks",
        rib_stride: int = 4,
    ) -> None:
        """
        Builds a fully enclosed, non-matchbox industrial corridor along `axis` ('x' or 'z'):
          - Double-layer floor: `y_floor-1` glowing conduit channel under `y_floor` walkable grate center + solid trim edges
          - Recessed side walls with periodic protruding structural rib buttresses & mid-height faction/industrial trim stripe
          - Arched overhead ceiling ribs with integrated light fixtures
        """
        if x1 > x2:
            x1, x2 = x2, x1
        if z1 > z2:
            z1, z2 = z2, z1
        y_sub = y_floor - 1
        y_top = y_floor + height + 1

        # Outer sealed shell + subfloor + air interior
        grid.fill(x1, y_sub - 1, z1, x2, y_top, z2, wall_base)
        grid.fill(x1 + 1, y_floor + 1, z1 + 1, x2 - 1, y_top - 1, z2 - 1, AIR)
        grid.fill(x1 + 1, y_floor, z1 + 1, x2 - 1, y_floor, z2 - 1, floor_edge)
        grid.fill(x1 + 1, y_sub, z1 + 1, x2 - 1, y_sub, z2 - 1, sub_channel)
        grid.fill(x1 + 1, y_top, z1 + 1, x2 - 1, y_top, z2 - 1, ceiling_block)

        if axis == "x":
            # Trim stripe along outer Z walls
            for z_wall in (z1, z2):
                grid.fill(x1, y_floor + 2, z_wall, x2, y_floor + 2, z_wall, trim_block)
            # Center double-layer illuminated grate channel if interior width >= 3
            if z2 - z1 >= 4:
                zc1, zc2 = z1 + 2, z2 - 2
                grid.fill(x1 + 1, y_floor, zc1, x2 - 1, y_floor, zc2, grate_block)
                for x in range(x1 + 1, x2):
                    blk = sub_light if (x % 3 == 0) else sub_channel
                    grid.fill(x, y_sub, zc1, x, y_sub, zc2, blk)
            # Periodic structural rib arches along X
            for x in range(x1 + 2, x2 - 1, rib_stride):
                if z2 - z1 >= 5:
                    grid.fill(x, y_floor + 1, z1 + 1, x, y_top - 1, z1 + 1, rib_block)
                    grid.fill(x, y_floor + 1, z2 - 1, x, y_top - 1, z2 - 1, rib_block)
                grid.fill(x, y_top - 1, z1 + 1, x, y_top - 1, z2 - 1, rib_block)
                mid_z = (z1 + z2) // 2
                grid.set(x, y_top - 1, mid_z, sub_light)
        else:
            for x_wall in (x1, x2):
                grid.fill(x_wall, y_floor + 2, z1, x_wall, y_floor + 2, z2, trim_block)
            if x2 - x1 >= 4:
                xc1, xc2 = x1 + 2, x2 - 2
                grid.fill(xc1, y_floor, z1 + 1, xc2, y_floor, z2 - 1, grate_block)
                for z in range(z1 + 1, z2):
                    blk = sub_light if (z % 3 == 0) else sub_channel
                    grid.fill(xc1, y_sub, z, xc2, y_sub, z, blk)
            for z in range(z1 + 2, z2 - 1, rib_stride):
                if x2 - x1 >= 5:
                    grid.fill(x1 + 1, y_floor + 1, z, x1 + 1, y_top - 1, z, rib_block)
                    grid.fill(x2 - 1, y_floor + 1, z, x2 - 1, y_top - 1, z, rib_block)
                grid.fill(x1 + 1, y_top - 1, z, x2 - 1, y_top - 1, z, rib_block)
                mid_x = (x1 + x2) // 2
                grid.set(mid_x, y_top - 1, z, sub_light)

    @staticmethod
    def catwalk_bridge(
        grid: VoxelGrid,
        x1: int,
        y_deck: int,
        z1: int,
        x2: int,
        z2: int,
        axis: str,
        deck_block: str = "minecraft:waxed_weathered_cut_copper",
        grate_center: str = "minecraft:waxed_copper_grate",
        railing_block: str = "minecraft:tuff_brick_wall",
        drop_gap_every: int = 0,
    ) -> None:
        """
        Builds an elevated tactical catwalk inside an existing multi-story chamber:
          - Grated center floor for downward sightlines & Wind-Charge sniping onto lodestone gate panels
          - Protective side railings with optional tactical jump-ambush openings every `drop_gap_every` blocks
        """
        if x1 > x2:
            x1, x2 = x2, x1
        if z1 > z2:
            z1, z2 = z2, z1
        grid.fill(x1, y_deck, z1, x2, y_deck, z2, deck_block)
        grid.fill(x1, y_deck + 1, z1, x2, y_deck + 3, z2, AIR)
        if axis == "x":
            if z2 - z1 >= 2:
                grid.fill(x1, y_deck, z1 + 1, x2, y_deck, z2 - 1, grate_center)
            for x in range(x1, x2 + 1):
                if drop_gap_every > 0 and ((x - x1) % drop_gap_every in (drop_gap_every // 2, drop_gap_every // 2 + 1)):
                    continue
                grid.set(x, y_deck + 1, z1, railing_block)
                grid.set(x, y_deck + 1, z2, railing_block)
        else:
            if x2 - x1 >= 2:
                grid.fill(x1 + 1, y_deck, z1, x2 - 1, y_deck, z2, grate_center)
            for z in range(z1, z2 + 1):
                if drop_gap_every > 0 and ((z - z1) % drop_gap_every in (drop_gap_every // 2, drop_gap_every // 2 + 1)):
                    continue
                grid.set(x1, y_deck + 1, z, railing_block)
                grid.set(x2, y_deck + 1, z, railing_block)

    @staticmethod
    def build_faction_base(
        grid: VoxelGrid,
        wing: str,
        x1: int,
        y_floor: int,
        z1: int,
        x2: int,
        z2: int,
        exit_facing: Cardinal,
        wall_block: str = "minecraft:polished_deepslate",
        rib_block: str = "minecraft:deepslate_bricks",
        floor_block: str = "minecraft:polished_tuff",
        ceiling_light: str = "minecraft:sea_lantern",
    ) -> BaseStationSpec:
        """
        Constructs an airtight, richly detailed faction base sanctuary (North=Cyan trim, East=Orange trim)
        and returns its exact `BaseStationSpec` with pre-wired screen wall, anvil+smith, shop, shelf, and 3x3 bank pad.
        Interior width & depth must each be >= 14 blocks (e.g. 16x14 outer box).
        """
        assert wing in ("north", "east")
        if x1 > x2:
            x1, x2 = x2, x1
        if z1 > z2:
            z1, z2 = z2, z1
        if (x2 - x1) < 14 or (z2 - z1) < 12:
            raise ValueError(f"Faction base ({x1},{z1})..({x2},{z2}) must be at least 15x13 outer footprint")

        trim = "minecraft:cyan_concrete" if wing == "north" else "minecraft:orange_concrete"
        glass = "minecraft:cyan_stained_glass" if wing == "north" else "minecraft:orange_stained_glass"
        pad_edge = "minecraft:prismarine_bricks" if wing == "north" else "minecraft:waxed_cut_copper"
        y_top = y_floor + 7

        # Sealed hull & interior
        grid.fill(x1, y_floor - 2, z1, x2, y_top, z2, wall_block)
        grid.fill(x1 + 1, y_floor, z1 + 1, x2 - 1, y_floor, z2 - 1, floor_block)
        grid.fill(x1 + 1, y_floor + 1, z1 + 1, x2 - 1, y_top - 1, z2 - 1, AIR)

        # Faction color trim belt + corner rib pilasters + recessed ceiling lights
        grid.fill(x1, y_floor + 2, z1, x2, y_floor + 2, z1, trim)
        grid.fill(x1, y_floor + 2, z2, x2, y_floor + 2, z2, trim)
        grid.fill(x1, y_floor + 2, z1, x1, y_floor + 2, z2, trim)
        grid.fill(x2, y_floor + 2, z1, x2, y_floor + 2, z2, trim)

        for rx in (x1 + 1, (x1 + x2) // 2 - 4, (x1 + x2) // 2 + 4, x2 - 1):
            for rz in (z1 + 1, z2 - 1):
                if x1 < rx < x2 and z1 < rz < z2:
                    grid.fill(rx, y_floor + 1, rz, rx, y_top - 1, rz, rib_block)

        cx = (x1 + x2) // 2
        cz = (z1 + z2) // 2
        grid.fill(cx - 3, y_top, cz - 2, cx + 3, y_top, cz + 2, ceiling_light)
        grid.fill(cx - 3, y_top - 1, cz - 2, cx + 3, y_top - 1, cz + 2, glass)

        # Orient stations cleanly relative to `exit_facing` (back wall gets the 7x4 black_concrete tactical screen!)
        yaw_map = {"north": 180.0, "south": 0.0, "east": -90.0, "west": 90.0}
        spawn_yaw = yaw_map[exit_facing]

        # Back wall tactical screen (`black_concrete` 7 wide x 4 tall, facing INTO the room toward `exit_facing`)
        if exit_facing == "north":
            # Exit is on -Z (z1), Back wall is on +Z (z2) facing NORTH
            grid.fill(cx - 3, y_floor + 1, z2, cx + 3, y_floor + 4, z2, "minecraft:black_concrete")
            screen_spec = ScreenWallSpec(anchor_block=(cx, y_floor + 2, z2), facing="north")
            spawn_blk = (cx, y_floor + 1, cz + 1)
            bank_cx, bank_cz = cx - 4, cz + 1
            smith_blk = (cx + 4, y_floor + 1, cz - 1)
            anvil_blk = (cx + 4, y_floor + 1, cz)
            smith_yaw, anvil_face = 0.0, "west"
            shop_blk, shop_yaw = (cx - 4, y_floor + 1, cz - 2), -90.0
            shelf_blk = (cx + 5, y_floor + 1, cz + 2)
        elif exit_facing == "south":
            # Exit is on +Z (z2), Back wall is on -Z (z1) facing SOUTH
            grid.fill(cx - 3, y_floor + 1, z1, cx + 3, y_floor + 4, z1, "minecraft:black_concrete")
            screen_spec = ScreenWallSpec(anchor_block=(cx, y_floor + 2, z1), facing="south")
            spawn_blk = (cx, y_floor + 1, cz - 1)
            bank_cx, bank_cz = cx + 4, cz - 1
            smith_blk = (cx - 4, y_floor + 1, cz + 1)
            anvil_blk = (cx - 4, y_floor + 1, cz)
            smith_yaw, anvil_face = 180.0, "east"
            shop_blk, shop_yaw = (cx + 4, y_floor + 1, cz + 2), 90.0
            shelf_blk = (cx - 5, y_floor + 1, cz - 2)
        elif exit_facing == "east":
            # Exit is on +X (x2), Back wall is on -X (x1) facing EAST
            grid.fill(x1, y_floor + 1, cz - 3, x1, y_floor + 4, cz + 3, "minecraft:black_concrete")
            screen_spec = ScreenWallSpec(anchor_block=(x1, y_floor + 2, cz), facing="east")
            spawn_blk = (cx - 1, y_floor + 1, cz)
            bank_cx, bank_cz = cx - 1, cz - 4
            smith_blk = (cx + 1, y_floor + 1, cz + 4)
            anvil_blk = (cx, y_floor + 1, cz + 4)
            smith_yaw, anvil_face = 90.0, "north"
            shop_blk, shop_yaw = (cx + 2, y_floor + 1, cz - 4), 0.0
            shelf_blk = (cx - 2, y_floor + 1, cz + 5)
        else:  # "west"
            # Exit is on -X (x1), Back wall is on +X (x2) facing WEST
            grid.fill(x2, y_floor + 1, cz - 3, x2, y_floor + 4, cz + 3, "minecraft:black_concrete")
            screen_spec = ScreenWallSpec(anchor_block=(x2, y_floor + 2, cz), facing="west")
            spawn_blk = (cx + 1, y_floor + 1, cz)
            bank_cx, bank_cz = cx + 1, cz + 4
            smith_blk = (cx - 1, y_floor + 1, cz - 4)
            anvil_blk = (cx, y_floor + 1, cz - 4)
            smith_yaw, anvil_face = -90.0, "south"
            shop_blk, shop_yaw = (cx - 2, y_floor + 1, cz + 4), 180.0
            shelf_blk = (cx + 2, y_floor + 1, cz - 5)

        # Place 3x3 glowing bank deposit pad on floor (`y_floor`), player feet at `y_floor + 1`
        grid.fill(bank_cx - 1, y_floor, bank_cz - 1, bank_cx + 1, y_floor, bank_cz + 1, pad_edge)
        grid.set(bank_cx, y_floor, bank_cz, ceiling_light)
        bank_aabb = AABB(bank_cx - 1, y_floor + 1, bank_cz - 1, bank_cx + 1, y_floor + 1, bank_cz + 1)

        # Place smith floor pedestal, anvil, shop pedestal, and shelf slab
        grid.set(smith_blk[0], y_floor, smith_blk[2], trim)
        grid.set(shop_blk[0], y_floor, shop_blk[2], trim)
        grid.set(anvil_blk[0], anvil_blk[1], anvil_blk[2], f"minecraft:anvil[facing={anvil_face}]")
        grid.set(shelf_blk[0], shelf_blk[1], shelf_blk[2], "minecraft:tuff_brick_slab[type=top,waterlogged=false]")

        # Spawn marker highlight
        grid.set(spawn_blk[0], y_floor, spawn_blk[2], ceiling_light)

        safe_box = AABB(x1 + 1, y_floor, z1 + 1, x2 - 1, y_top - 1, z2 - 1)
        return BaseStationSpec(
            wing=wing,  # type: ignore[arg-type]
            spawn_block=spawn_blk,
            spawn_yaw=spawn_yaw,
            safe_boxes=[safe_box],
            bank_pad=bank_aabb,
            smith_block=smith_blk,
            smith_yaw=smith_yaw,
            anvil_block=anvil_blk,
            anvil_facing=anvil_face,  # type: ignore[arg-type]
            shop_block=shop_blk,
            shop_yaw=shop_yaw,
            shelf_block=shelf_blk,
            screen_wall=screen_spec,
        )

    @staticmethod
    def install_gate_portal(
        grid: VoxelGrid,
        gate_id: str,
        display_code: str,
        team_hint: str,
        bit_index: int,
        barrier_box: AABB,
        panel_positions: list[tuple[str, tuple[int, int, int], tuple[int, int, int], tuple[float, float, float]]],
        initial_open: bool = False,
        closed_block: str = "minecraft:iron_bars",
        interlock_peer: Optional[str] = None,
        gate_kind: str = "vertical",
        linked_floor_boxes: Optional[list[AABB]] = None,
        linked_floor_block: str = "minecraft:waxed_copper_grate",
        mutual_interlock: bool = False,
    ) -> GateSpec:
        """
        Places the physical gate barrier (in its initial state), any linked horizontal copper-grate
        floor decks, plus its lodestone magnet switch blocks and waxed_copper_bulb status indicators
        into `grid`, returning the matching `GateSpec`.
        `panel_positions`: list of `(panel_suffix, lodestone_xyz, bulb_xyz, label_xyz)`.
        """
        lfb = list(linked_floor_boxes) if linked_floor_boxes else []
        grid.fill_box(barrier_box, AIR if initial_open else closed_block)
        for fb in lfb:
            if gate_kind == "floor":
                # Same phase as barrier_box (open -> air, closed -> solid grate)
                grid.fill_box(fb, AIR if initial_open else linked_floor_block)
            else:
                # Inverse interlock with vertical gate (vertical open -> floor drops to air; vertical closed -> floor solid!)
                grid.fill_box(fb, AIR if initial_open else linked_floor_block)
        lit_str = "true" if initial_open else "false"
        panels: list[GatePanelSpec] = []
        for suffix, lpos, bpos, lblpos in panel_positions:
            grid.set(lpos[0], lpos[1], lpos[2], "minecraft:lodestone")
            grid.set(bpos[0], bpos[1], bpos[2], f"minecraft:waxed_copper_bulb[lit={lit_str},powered=false]")
            panels.append(
                GatePanelSpec(
                    panel_id=f"{gate_id}_{suffix}",
                    lodestone_pos=lpos,
                    bulb_pos=bpos,
                    label_pos=lblpos,
                )
            )
        return GateSpec(
            gate_id=gate_id,
            display_code=display_code,
            team_hint=team_hint,  # type: ignore[arg-type]
            bit_index=bit_index,
            initial_open=initial_open,
            barrier_box=barrier_box,
            closed_block=closed_block,
            interlock_peer=interlock_peer,
            panels=panels,
            gate_kind=gate_kind,  # type: ignore[arg-type]
            linked_floor_boxes=lfb,
            linked_floor_block=linked_floor_block,
            mutual_interlock=mutual_interlock,
        )

    @staticmethod
    def embed_ore_pocket(
        grid: VoxelGrid,
        ox: int,
        oy: int,
        oz: int,
        expose_dir: tuple[int, int, int],
        ore_block: str,
        host_block: str = "minecraft:tuff_bricks",
        accent_block: Optional[str] = None,
    ) -> tuple[int, int, int]:
        """
        Embeds a single `ore_block` at `(ox, oy, oz)` inside a solid host-rock / crystal vein pocket
        so at least 4..5 of its 6 cardinal neighbors are solid `host_block`/`accent_block`, while the
        exposed face `(ox + edx, oy + edy, oz + edz)` (and player eye clearance in front of it) is kept AIR!
        """
        edx, edy, edz = expose_dir
        DIRS6 = ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1))
        for i, (dx, dy, dz) in enumerate(DIRS6):
            nx, ny, nz = ox + dx, oy + dy, oz + dz
            if (dx, dy, dz) == (edx, edy, edz):
                grid.set(nx, ny, nz, AIR)
                if edy == 0:
                    # Also ensure player head/feet 2-block standing space directly in front of the vein face is clear!
                    if grid.get(nx, ny - 1, nz) == AIR or not grid.get(nx, ny - 1, nz).endswith(("slab[type=bottom,waterlogged=false]",)):
                        pass
                    # If ny is 1 block above floor (foot level), clear ny+1 (head level); if ny is 2 blocks above floor (eye level), clear ny-1 (foot level)
                    below_front = grid.get(nx, ny - 1, nz)
                    below2_front = grid.get(nx, ny - 2, nz)
                    if below_front != AIR and below2_front != AIR and grid.get(nx, ny + 1, nz) != AIR:
                        # Foot-level ore pocket: clear head-level overhang in front of ore
                        grid.set(nx, ny + 1, nz, AIR)
                    elif below_front != AIR and below2_front != AIR:
                        grid.set(nx, ny + 1, nz, AIR)
            else:
                cur = grid.get(nx, ny, nz)
                if cur == AIR:
                    blk = accent_block if (accent_block and i % 2 == 1) else host_block
                    grid.set(nx, ny, nz, blk)
        grid.set(ox, oy, oz, ore_block)
        return (ox, oy, oz)

    @staticmethod
    def breached_ore_vein(
        grid: VoxelGrid,
        ox: int,
        oy: int,
        oz: int,
        expose_dir: tuple[int, int, int],
        ore_block: str,
        rock_primary: str = "minecraft:smooth_basalt",
        rock_secondary: str = "minecraft:blackstone",
        crust_slab: Optional[str] = "minecraft:blackstone_slab[type=bottom,waterlogged=false]",
    ) -> tuple[int, int, int]:
        """
        Carves a geologically plausible breached hydrothermal / slag ore vein pocket:
        wraps the ore in natural host rock (`rock_primary` / `rock_secondary`, never clean masonry),
        optionally caps the top face with a traversable slag slab, and guarantees 4..5 solid adjacent
        host-rock faces + clear 2-block mining standing space along `expose_dir`.
        """
        edx, edy, edz = expose_dir
        DIRS6 = ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1))
        for i, (dx, dy, dz) in enumerate(DIRS6):
            nx, ny, nz = ox + dx, oy + dy, oz + dz
            if (dx, dy, dz) == (edx, edy, edz):
                grid.set(nx, ny, nz, AIR)
                if edy == 0:
                    grid.set(nx, ny + 1, nz, AIR)
            elif dy == 1 and crust_slab is not None and edy == 0:
                grid.set(nx, ny, nz, crust_slab)
            else:
                blk = rock_secondary if (i % 2 == 1) else rock_primary
                grid.set(nx, ny, nz, blk)
        # Replace immediate rear/side masonry halo with raw host rock so ore never touches finished bricks
        for dx in (-1, 0, 1):
            for dz in (-1, 0, 1):
                if (dx, dz) == (0, 0) or (dx, dz) == (edx, edz):
                    continue
                cur = grid.get(ox + dx, oy, oz + dz)
                if cur in ("minecraft:tuff_bricks", "minecraft:chiseled_tuff_bricks", "minecraft:polished_tuff", "minecraft:quartz_bricks"):
                    grid.set(ox + dx, oy, oz + dz, rock_primary if ((ox + dx + oz + dz) % 2 == 0) else rock_secondary)
        grid.set(ox, oy, oz, ore_block)
        return (ox, oy, oz)
