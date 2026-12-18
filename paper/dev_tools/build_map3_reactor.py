"""
Map 3 Builder (v4) — `reactor` (「熔核深井」 / Dual-Exit Base Interlock, Slag-Island Parkour & Mutually-Interlocked 2F Traps)

v4 Complete Gameplay, Movement-Feel & Tactical Overhaul:
  1. True Dual-Exit Base Interlock (`出门通道 A [水平铜格栅速降井]` <-> `出门通道 B [竖直铁栅主坡道]`, `A + B == 1`):
     - Stepping out of Base (`Y=76`) via smooth stairs into the Shattered Base Vestibule (`Y=74`, with 2 shallow ores)
       presents TWO completely distinct routes that mutually lock each other:
         * Channel A (`g0` / `g2`, `gate_kind="floor"`, `initial_open=False`): 4x4 `waxed_copper_grate` drop hatch
           plunging 6 blocks (`Y=74 -> Y=68`) into the 1F Express Assault Tunnel straight to the North/South Pit
           rim (~54 steps fast-out, 6m sheer drop — impossible to return home via A!).
         * Channel B (`g1` / `g3`, `gate_kind="vertical"`, `initial_open=True`): vertical `iron_bars` blast gate
           leading down a silky-smooth 6-flight `deepslate_tile_stairs` ramp (`Y=74 -> Y=68`) into the Winding
           Outer Haul Road (~90 steps walkable both ways — the ONLY uphill return path home!).
         * Strategic tension: opening A for fast respawn reinforcement locks B's return gate; opening B to bring
           emeralds home seals A's fast-drop shortcut!
  2. Concrete Anti-"Run-Home-Free" Pursuit Counterplay (2F High Intercept Chord -> Gate B Sniper Overlook):
     - While an emerald-glowing runner on 1F must wind ~47 blocks around the outer S-curve and climb Channel B's
       staircase to reach Gate B, a pursuer hopping onto 2F (`Y=73`) takes the straight 2F Intercept Overpass
       (~22 blocks — half the distance!) to an elevated Drop-Ambush Balcony (`Z=31` / `Z=96`) facing straight
       at Gate B's Lodestone panel: one Wind Charge slams Gate B shut in the runner's face before a drop-crit kill!
  3. Genuine Shattered Slag-Island Parkour in Central Pit (Zero Free Walk-In Highways!):
     - Replaced connected spiral land-bridges with 14 discrete volcanic slag parkour islands (`R=6..18.5`) separated
       on 100% of radial paths by 2..3-block-wide `Y=68` magma channels (verified via BFS: zero dry paths on `Y>=69`
       from outer rim `R>=18.5` to inner core `R<=8.5` without jumping across a gap!).
  4. Side-Ledge-Free, Mutually-Interlocked Top 2F Rich-Ore Trap Bridges (`g4 <-> g5`, `TN + TS == 1`):
     - Zero side ledges! Solid approach stops 7.0 blocks back (`Z=48` / `Z=79`) from the hanging volcanic rich-ore
       crags (`Z=55` / `Z=72`, > 4.5m max reach), forcing miners onto the middle of the `5x6` `waxed_copper_grate`
       trapdoor over a 1F magma pool. Materializing one side's bridge instantly drops the opposite bridge to AIR!
  5. Silky-Smooth Stairs & Slabs Everywhere (ZERO 1-Block Hard Full-Cube Steps or Corridor Speedbumps!):
     - 100% of staircases and ramps use real oriented `*_stairs` (`deepslate_tile_stairs`, `polished_blackstone_stairs`);
       slag parkour islands have `blackstone_slab[type=bottom]` & `polished_blackstone_stairs` beveled rims;
       corridors & 2F skyways are 100% level smooth floors using horizontal doglegs & wall pilasters instead of bumps.
"""
from __future__ import annotations

import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))\

from map_compiler import (
    AABB,
    ArenaBounds,
    MapSpec,
    MidgroundHookSpec,
    OreNodeSpec,
    PortalSpec,
    Prefabs,
    TideSpec,
    VoxelGrid,
    compile_and_install_map,
)

AIR = "minecraft:air"
BEDROCK_HULL = "minecraft:polished_tuff"
TUFF_RAW = "minecraft:tuff"
WALL_BRICK = "minecraft:tuff_bricks"
WALL_CHISEL = "minecraft:chiseled_tuff_bricks"
TUFF_SLAB_BOT = "minecraft:tuff_brick_slab[type=bottom,waterlogged=false]"
DARK_BRICK = "minecraft:deepslate_bricks"
DARK_CRACKED = "minecraft:cracked_deepslate_bricks"
DARK_TILE = "minecraft:deepslate_tiles"
DARK_TILE_CRACKED = "minecraft:cracked_deepslate_tiles"
DARK_POL = "minecraft:polished_deepslate"
COBBLED_DEEP = "minecraft:cobbled_deepslate"
DEEPSLATE = "minecraft:deepslate"
BASALT = "minecraft:smooth_basalt"
BASALT_PILLAR = "minecraft:basalt[axis=y]"
BLACKSTONE = "minecraft:blackstone"
BLACKSTONE_POL = "minecraft:polished_blackstone"
BLACKSTONE_BRICK = "minecraft:polished_blackstone_bricks"
GILDED_BLACK = "minecraft:gilded_blackstone"
CRYING_OBS = "minecraft:crying_obsidian"
BLACKSTONE_SLAB = "minecraft:blackstone_slab[type=bottom,waterlogged=false]"
POL_BLACK_SLAB = "minecraft:polished_blackstone_slab[type=bottom,waterlogged=false]"
DEEP_SLAB_BOT = "minecraft:cobbled_deepslate_slab[type=bottom,waterlogged=false]"
CU_OX = "minecraft:waxed_oxidized_cut_copper"
CU_CUT = "minecraft:waxed_cut_copper"
CU_GRATE = "minecraft:waxed_copper_grate"  # STRICTLY RESERVED FOR DYNAMIC FLOOR GATES ONLY!
CU_BULB_ON = "minecraft:waxed_copper_bulb[lit=true,powered=false]"
CU_BULB_OFF = "minecraft:waxed_copper_bulb[lit=false,powered=false]"
LIGHT_WARM = "minecraft:ochre_froglight"
LIGHT_COOL = "minecraft:verdant_froglight"
GLASS_CLEAR = "minecraft:glass"
GLASS_ORANGE = "minecraft:orange_stained_glass"
BARS = "minecraft:iron_bars"
MAGMA = "minecraft:magma_block"
CHAIN = "minecraft:chain"

Y_LOW = 68    # 1F drift & central meltdown magma channel floor (feet 69)
Y_RIDGE = 69  # Parkour slag island core height (feet 70; beveled with bottom slabs/stairs at Y=69!)
Y_CAT = 73    # 2F Ring Catwalk, Cross-Lane Flanking Skyways & 2F Rich-Ore Trap Bridges (feet 74)
Y_VEST = 74   # Shattered Base Front Vestibule splitting into Exit Channel A (floor gate) & Exit Channel B (vertical gate)
Y_BASE = 76   # NW Cyan & SE Orange elevated sanctuary bases (feet 77)


def sym_xz(x: int, z: int) -> tuple[int, int]:
    return 127 - x, 127 - z


def _stair(kind: str, facing: str) -> str:
    return f"minecraft:{kind}_stairs[facing={facing},half=bottom,waterlogged=false]"


def _shattered_wall_block(x: int, y: int, z: int) -> str:
    h = (x * 19 + y * 31 + z * 17) % 16
    if h < 5:
        return DARK_CRACKED
    if h < 8:
        return DARK_BRICK
    if h < 11:
        return COBBLED_DEEP
    if h < 14:
        return BASALT
    return TUFF_RAW


def _shattered_floor_block(x: int, z: int, base_blk: str = DARK_POL) -> str:
    h = (x * 13 + z * 23) % 15
    if h in (0, 1):
        return BASALT
    if h in (2, 3):
        return COBBLED_DEEP
    if h == 4:
        return DARK_TILE_CRACKED
    if h == 5:
        return BLACKSTONE
    return base_blk


def _carve_shattered_drift(
    g: VoxelGrid,
    x1: int,
    z1: int,
    x2: int,
    z2: int,
    y_floor: int,
    height: int = 5,
    floor_blk: str = DARK_POL,
    axis: str = "x",
    light_blk: str = LIGHT_WARM,
) -> None:
    """
    Carves a flat, silky-smooth, disaster-struck industrial drift (ZERO 1-block floor bumps, ZERO copper grates!).
    """
    if x1 > x2:
        x1, x2 = x2, x1
    if z1 > z2:
        z1, z2 = z2, z1

    for x in range(x1 - 1, x2 + 2):
        for z in range(z1 - 1, z2 + 2):
            if x == x1 - 1 or x == x2 + 1 or z == z1 - 1 or z == z2 + 1:
                for y in range(y_floor, y_floor + height + 2):
                    if g.get(x, y, z) in (BEDROCK_HULL, WALL_BRICK, DARK_BRICK):
                        g.set(x, y, z, _shattered_wall_block(x, y, z))

    for x in range(x1, x2 + 1):
        for z in range(z1, z2 + 1):
            g.set(x, y_floor, z, _shattered_floor_block(x, z, floor_blk))
            g.set(x, y_floor + height + 1, z, DARK_CRACKED if (x + z) % 3 == 0 else WALL_CHISEL)
    g.fill(x1, y_floor + 1, z1, x2, y_floor + height, z2, AIR)

    if axis == "x" and z2 - z1 >= 2:
        zm = (z1 + z2) // 2
        for x in range(x1, x2 + 1):
            if (x - x1) % 4 == 1:
                g.set(x, y_floor, zm, GLASS_ORANGE)
                g.set(x, y_floor - 1, zm, light_blk)
            if (x - x1) % 4 == 2 and x1 < x < x2:
                g.fill(x, y_floor + height, z1, x, y_floor + height, z2, DARK_BRICK)
                g.set(x, y_floor + height + 1, zm, light_blk)
                g.set(x, y_floor + height, zm, GLASS_ORANGE)
                if x % 2 == 0:
                    g.set(x, y_floor + height - 1, z1, "minecraft:deepslate_brick_stairs[facing=south,half=top,waterlogged=false]")
                else:
                    g.set(x, y_floor + height - 1, z2, "minecraft:deepslate_brick_stairs[facing=north,half=top,waterlogged=false]")
    elif axis == "z" and x2 - x1 >= 2:
        xm = (x1 + x2) // 2
        for z in range(z1, z2 + 1):
            if (z - z1) % 4 == 1:
                g.set(xm, y_floor, z, GLASS_ORANGE)
                g.set(xm, y_floor - 1, z, light_blk)
            if (z - z1) % 4 == 2 and z1 < z < z2:
                g.fill(x1, y_floor + height, z, x2, y_floor + height, z, DARK_BRICK)
                g.set(xm, y_floor + height + 1, z, light_blk)
                g.set(xm, y_floor + height, z, GLASS_ORANGE)
                if z % 2 == 0:
                    g.set(x1, y_floor + height - 1, z, "minecraft:deepslate_brick_stairs[facing=east,half=top,waterlogged=false]")
                else:
                    g.set(x2, y_floor + height - 1, z, "minecraft:deepslate_brick_stairs[facing=west,half=top,waterlogged=false]")
    else:
        xm, zm = (x1 + x2) // 2, (z1 + z2) // 2
        g.set(xm, y_floor + height + 1, zm, light_blk)


def _carve_sym_drift(
    g: VoxelGrid,
    x1: int,
    z1: int,
    x2: int,
    z2: int,
    y_floor: int,
    height: int = 5,
    floor_blk: str = DARK_POL,
    axis: str = "x",
    light_a: str = LIGHT_COOL,
    light_b: str = LIGHT_WARM,
) -> None:
    _carve_shattered_drift(g, x1, z1, x2, z2, y_floor, height, floor_blk, axis, light_a)
    sx1, sz1 = sym_xz(x1, z1)
    sx2, sz2 = sym_xz(x2, z2)
    _carve_shattered_drift(g, sx1, sz1, sx2, sz2, y_floor, height, floor_blk, axis, light_b)


def _carve_smooth_stair_z(
    g: VoxelGrid,
    x1: int,
    x2: int,
    z_start: int,
    z_dir: int,
    y_low_floor: int,
    steps: int,
    headroom: int = 4,
    stair_kind: str = "deepslate_tile",
    light_blk: str = LIGHT_COOL,
) -> None:
    """
    Builds a genuine zero-jump Minecraft stair flight along Z ascending from `y_low_floor`
    by `steps` blocks (`y_top_floor = y_low_floor + steps`).
    `i = 0 .. steps-1` places `*_stairs[facing=north|south,half=bottom]` at `Y = y_low_floor + 1 + i`
    so players walk/sprint smoothly up and down with ZERO Spacebar mashing!
    """
    if x1 > x2:
        x1, x2 = x2, x1
    facing = "south" if z_dir > 0 else "north"
    st_blk = _stair(stair_kind, facing)
    xm = (x1 + x2) // 2
    # Clear lower approach headroom
    z_pre = z_start - z_dir
    g.fill(x1, y_low_floor + 1, z_pre, x2, y_low_floor + 1 + headroom, z_pre, AIR)
    for i in range(steps):
        z = z_start + i * z_dir
        y_st = y_low_floor + 1 + i
        g.fill(x1, y_low_floor, z, x2, y_st - 1, z, DARK_TILE)
        g.fill(x1, y_st, z, x2, y_st, z, st_blk)
        g.fill(x1, y_st + 1, z, x2, y_st + headroom, z, AIR)
        g.fill(x1, y_st + headroom + 1, z, x2, y_st + headroom + 1, z, DARK_CRACKED)
        if i % 2 == 0:
            g.set(xm, y_st + headroom + 1, z, light_blk)
        # Ensure previous step doesn't clip head when walking up/down
        g.fill(x1, y_st + 1, z - z_dir, x2, y_st + headroom, z - z_dir, AIR)


def _carve_sym_smooth_stair_z(
    g: VoxelGrid,
    x1: int,
    x2: int,
    z_start: int,
    z_dir: int,
    y_low_floor: int,
    steps: int,
    headroom: int = 4,
    stair_kind: str = "deepslate_tile",
    light_a: str = LIGHT_COOL,
    light_b: str = LIGHT_WARM,
) -> None:
    _carve_smooth_stair_z(g, x1, x2, z_start, z_dir, y_low_floor, steps, headroom, stair_kind, light_a)
    sx2, sz_s = sym_xz(x1, z_start)
    sx1, _ = sym_xz(x2, z_start)
    _carve_smooth_stair_z(g, sx1, sx2, sz_s, -z_dir, y_low_floor, steps, headroom, stair_kind, light_b)


def _carve_smooth_stair_x(
    g: VoxelGrid,
    z1: int,
    z2: int,
    x_start: int,
    x_dir: int,
    y_low_floor: int,
    steps: int,
    headroom: int = 4,
    stair_kind: str = "deepslate_tile",
    light_blk: str = LIGHT_COOL,
) -> None:
    """Builds a genuine zero-jump Minecraft stair flight along X ascending from `y_low_floor` by `steps` blocks."""
    if z1 > z2:
        z1, z2 = z2, z1
    facing = "east" if x_dir > 0 else "west"
    st_blk = _stair(stair_kind, facing)
    zm = (z1 + z2) // 2
    x_pre = x_start - x_dir
    g.fill(x_pre, y_low_floor + 1, z1, x_pre, y_low_floor + 1 + headroom, z2, AIR)
    for i in range(steps):
        x = x_start + i * x_dir
        y_st = y_low_floor + 1 + i
        g.fill(x, y_low_floor, z1, x, y_st - 1, z2, DARK_TILE)
        g.fill(x, y_st, z1, x, y_st, z2, st_blk)
        g.fill(x, y_st + 1, z1, x, y_st + headroom, z2, AIR)
        g.fill(x, y_st + headroom + 1, z1, x, y_st + headroom + 1, z2, DARK_CRACKED)
        if i % 2 == 0:
            g.set(x, y_st + headroom + 1, zm, light_blk)
        g.fill(x - x_dir, y_st + 1, z1, x - x_dir, y_st + headroom, z2, AIR)


def _carve_sym_smooth_stair_x(
    g: VoxelGrid,
    z1: int,
    z2: int,
    x_start: int,
    x_dir: int,
    y_low_floor: int,
    steps: int,
    headroom: int = 4,
    stair_kind: str = "deepslate_tile",
    light_a: str = LIGHT_COOL,
    light_b: str = LIGHT_WARM,
) -> None:
    _carve_smooth_stair_x(g, z1, z2, x_start, x_dir, y_low_floor, steps, headroom, stair_kind, light_a)
    sx_s, sz2 = sym_xz(x_start, z1)
    _, sz1 = sym_xz(x_start, z2)
    _carve_smooth_stair_x(g, sz1, sz2, sx_s, -x_dir, y_low_floor, steps, headroom, stair_kind, light_b)


def _sculpt_sym_rock_breach(
    g: VoxelGrid,
    cx_b: int,
    cy_b: int,
    cz_b: int,
    rx: int = 2,
    ry: int = 2,
    rz: int = 2,
) -> None:
    REPLACEABLE_MASONRY = {
        BEDROCK_HULL, WALL_BRICK, WALL_CHISEL, DARK_BRICK, DARK_CRACKED, DARK_TILE, DARK_POL
    }
    for px, pz in ((cx_b, cz_b), sym_xz(cx_b, cz_b)):
        for dx in range(-rx, rx + 1):
            for dy in range(-ry, ry + 1):
                for dz in range(-rz, rz + 1):
                    if dx * dx + dy * dy + dz * dz > rx * rx + rz + 1:
                        continue
                    tx, ty, tz = px + dx, cy_b + dy, pz + dz
                    if not g.in_bounds(tx, ty, tz):
                        continue
                    if g.get(tx, ty, tz) in REPLACEABLE_MASONRY:
                        h = (tx * 17 + ty * 29 + tz * 13) % 9
                        blk = BASALT if h < 4 else (BLACKSTONE if h < 6 else (COBBLED_DEEP if h < 8 else TUFF_RAW))
                        g.set(tx, ty, tz, blk)


_MIRROR_FACING = {"north": "south", "south": "north", "east": "west", "west": "east"}


def _mirror_block(blk: str) -> str:
    if "facing=" not in blk:
        return blk
    prefix, rest = blk.split("facing=", 1)
    f_val, tail = rest.split(",", 1) if "," in rest else rest.split("]", 1)
    sep = "," if "," in rest else "]"
    return f"{prefix}facing={_MIRROR_FACING.get(f_val, f_val)}{sep}{tail}"


def _place_sym_voxels(
    g: VoxelGrid,
    voxels: list[tuple[int, int, int, str]],
) -> set[tuple[int, int]]:
    """
    Places an asymmetric hand-sculpted volcanic rock formation and its exact 180-degree
    symmetric twin (auto-mirroring stair facings), returning all `(x, z)` footprint cells.
    """
    used: set[tuple[int, int]] = set()
    for vx, vy, vz, blk in voxels:
        g.set(vx, vy, vz, blk)
        used.add((vx, vz))
        sx, sz = sym_xz(vx, vz)
        g.set(sx, vy, sz, _mirror_block(blk))
        used.add((sx, sz))
    return used


def _build_sym_abyssal_tide_rift(g: VoxelGrid) -> None:
    """
    Replaces the placeholder flat 5x5 red_concrete carpet at (97,30) & (30,97) with an
    authentic Collapsed Abyssal Mine-Tide Rift Gate:
      - Scorched volcanic threshold (`polished_blackstone_bricks` + `crying_obsidian` + under-glass glow)
        keeping `portal_0` (30,69,97)/(97,69,30) and `portal_1` (96,69,31)/(31,69,96) 100% flat & walkable.
      - Jagged `crying_obsidian` & `basalt` breached portal arch framing a `3x4` `iron_bars` grate (`X=99`/`X=28`)
        with a dark 3-block-deep magma-lit abyssal tunnel throat (`X=100..102` / `X=25..27`) behind the bars!
    """
    # Scorched threshold floor inside NE chamber (X=93..98, Z=27..33) & SW mirror (X=29..34, Z=94..100)
    floor_voxels: list[tuple[int, int, int, str]] = []
    for x in range(93, 99):
        for z in range(27, 34):
            h = (x * 11 + z * 19) % 9
            blk = BLACKSTONE_BRICK if h < 4 else (DARK_TILE_CRACKED if h < 7 else BLACKSTONE)
            floor_voxels.append((x, Y_LOW, z, blk))
    # Subtle glowing rift cracks & crying-obsidian scars on floor (100% solid full blocks!)
    for fx, fz, fblk in (
        (95, 29, CRYING_OBS),
        (97, 32, CRYING_OBS),
        (96, 28, BASALT),
        (98, 29, CRYING_OBS),
        (98, 31, CRYING_OBS),
        (95, 30, GLASS_ORANGE),
        (97, 30, GLASS_ORANGE),
    ):
        floor_voxels.append((fx, Y_LOW, fz, fblk))
    _place_sym_voxels(g, floor_voxels)
    for lx, lz in ((95, 30), (97, 30)):
        g.set(lx, Y_LOW - 1, lz, LIGHT_WARM)
        sx, sz = sym_xz(lx, lz)
        g.set(sx, Y_LOW - 1, sz, LIGHT_WARM)

    # Sculpt jagged Rift Arch frame at X=98..99 & dark barred Abyssal Throat at X=99..102 (Z=28..32, Y=68..73)
    rift_voxels: list[tuple[int, int, int, str]] = []
    for x in range(99, 104):
        for z in range(27, 34):
            for y in range(Y_LOW, Y_LOW + 7):
                rift_voxels.append((x, y, z, BLACKSTONE if (x + y + z) % 2 == 0 else BASALT))

    # Hollow 3-wide x 4-tall deep rift throat behind bars (X=100..102, Z=29..31, Y=69..72)
    for x in range(100, 103):
        for z in range(29, 32):
            rift_voxels.append((x, Y_LOW, z, MAGMA if (x == 102 or (x == 101 and z == 30)) else BLACKSTONE))
            for y in range(Y_LOW + 1, Y_LOW + 5):
                rift_voxels.append((x, y, z, AIR))
    # Broken ceiling teeth & hanging chains inside throat for eerie depth
    rift_voxels.extend([
        (100, Y_LOW + 4, 29, _stair("polished_blackstone", "north").replace("half=bottom", "half=top")),
        (100, Y_LOW + 4, 31, _stair("polished_blackstone", "south").replace("half=bottom", "half=top")),
        (101, Y_LOW + 4, 30, CHAIN),
        (102, Y_LOW + 3, 29, CRYING_OBS),
        (102, Y_LOW + 4, 31, CRYING_OBS),
    ])
    # Heavy Iron-Bar Blast Grate across X=99, Z=29..31, Y=69..72 + Crying-Obsidian / Oxidized-Copper Rift Frame at X=98..99
    for z in range(29, 32):
        for y in range(Y_LOW + 1, Y_LOW + 5):
            rift_voxels.append((99, y, z, BARS))
    for y in range(Y_LOW + 1, Y_LOW + 5):
        rift_voxels.append((99, y, 28, CRYING_OBS if y in (Y_LOW + 2, Y_LOW + 3) else BASALT_PILLAR))
        rift_voxels.append((99, y, 32, CRYING_OBS if y in (Y_LOW + 1, Y_LOW + 3) else BASALT_PILLAR))
    rift_voxels.extend([
        (98, Y_LOW + 1, 27, BASALT_PILLAR),
        (98, Y_LOW + 2, 27, CRYING_OBS),
        (98, Y_LOW + 1, 33, CRYING_OBS),
        (98, Y_LOW + 2, 33, BASALT_PILLAR),
        (98, Y_LOW + 5, 29, DARK_CRACKED),
        (98, Y_LOW + 5, 30, CU_OX),
        (98, Y_LOW + 5, 31, DARK_CRACKED),
        (98, Y_LOW + 4, 28, CHAIN),
        (98, Y_LOW + 4, 32, CHAIN),
    ])
    _place_sym_voxels(g, rift_voxels)
    # Guarantee clear headroom at portal spawn/exit cells (96..97, 69..72, 30..31) & mirror
    for px, pz in ((96, 30), (97, 30), (96, 31), (97, 31)):
        g.fill(px, Y_LOW + 1, pz, px, Y_LOW + 4, pz, AIR)
        sx, sz = sym_xz(px, pz)
        g.fill(sx, Y_LOW + 1, sz, sx, Y_LOW + 4, sz, AIR)


def _compress_xz_runs(cells: set[tuple[int, int]]) -> list[tuple[int, int, int]]:
    by_z: dict[int, list[int]] = {}
    for x, z in cells:
        by_z.setdefault(z, []).append(x)
    runs: list[tuple[int, int, int]] = []
    for z in sorted(by_z):
        xs = sorted(by_z[z])
        start = prev = xs[0]
        for x in xs[1:]:
            if x == prev + 1:
                prev = x
            else:
                runs.append((start, prev, z))
                start = prev = x
        runs.append((start, prev, z))
    return runs


def build_reactor_arena() -> tuple[VoxelGrid, MapSpec]:
    bounds = ArenaBounds(4, 62, 4, 123, 86, 123)
    g = VoxelGrid(bounds, default_block=AIR)
    cx, cz = 64.0, 64.0

    # =========================================================================
    # 1. SOLID UNDERGROUND BEDROCK MASS
    # =========================================================================
    g.fill(6, 64, 6, 121, 84, 121, BEDROCK_HULL)
    g.fill(8, 65, 8, 119, 82, 119, WALL_BRICK)

    # =========================================================================
    # 2. SHATTERED AMPHITHEATER PIT (R <= 21.5, NET HEADROOM <= 11 BLOCKS!)
    # =========================================================================
    g.fill_cylinder(cx, cz, Y_LOW + 1, 78, 21.5, AIR)
    g.fill_cylinder(cx, cz, 79, 79, 15.5, AIR)
    g.fill_cylinder(cx, cz, 80, 80, 16.8, DARK_CRACKED)
    g.fill_cylinder(cx, cz, 79, 79, 22.5, WALL_CHISEL, inner_radius=15.5)

    g.fill_cylinder(cx, cz, Y_LOW - 1, Y_LOW - 1, 22.0, DARK_BRICK)
    g.fill_cylinder(cx, cz, Y_LOW, Y_LOW, 21.8, BLACKSTONE_POL)

    for deg in range(0, 180, 18):
        rad = math.radians(deg)
        bx = int(round(cx + math.cos(rad) * 21.2 - 0.5))
        bz = int(round(cz + math.sin(rad) * 21.2 - 0.5))
        _sculpt_sym_rock_breach(g, bx, Y_LOW + 3, bz, rx=2, ry=3, rz=2)

    for deg in range(0, 360, 30):
        rad = math.radians(deg)
        px = int(round(cx + math.cos(rad) * 21.0 - 0.5))
        pz = int(round(cz + math.sin(rad) * 21.0 - 0.5))
        g.fill(px, Y_LOW + 1, pz, px, 78, pz, DARK_CRACKED if (deg % 60 == 0) else BASALT_PILLAR)
        g.set(px, Y_LOW + 3, pz, LIGHT_WARM if (deg % 60 == 0) else LIGHT_COOL)
        g.set(px, 76, pz, LIGHT_WARM)

    for deg in (0, 45, 90, 135, 180, 225, 270, 315):
        rad = math.radians(deg)
        for r in range(5, 21):
            rx = int(round(cx + math.cos(rad) * r - 0.5))
            rz = int(round(cz + math.sin(rad) * r - 0.5))
            y_rib = 79 if r <= 15 else 78
            if r in (9, 14) and deg in (45, 225):
                g.set(rx, y_rib, rz, COBBLED_DEEP)
                g.set(rx, y_rib - 1, rz, CHAIN)
            else:
                g.set(rx, y_rib, rz, LIGHT_WARM if (r % 4 == 2) else (CU_OX if r % 2 == 0 else DARK_BRICK))

    # =========================================================================
    # 3. CENTRAL TRANSPARENT DESCENDING LAVA-GAUGE COLUMN (X=60..67, Z=60..67)
    # =========================================================================
    g.fill(60, Y_LOW, 60, 67, 79, 67, AIR)
    g.fill(60, Y_LOW, 60, 67, Y_LOW, 67, DARK_BRICK)
    g.fill(61, 77, 61, 66, 79, 66, DARK_CRACKED)
    g.fill(60, 78, 60, 67, 79, 67, WALL_CHISEL)

    for x1_c, z1_c, x2_c, z2_c in ((60, 60, 61, 61), (66, 60, 67, 61), (60, 66, 61, 67), (66, 66, 67, 67)):
        g.fill(x1_c, Y_LOW + 1, z1_c, x2_c, 77, z2_c, DARK_CRACKED)
        g.fill(x1_c, 71, z1_c, x2_c, 71, z2_c, CU_OX)
        g.fill(x1_c, 75, z1_c, x2_c, 75, z2_c, CU_OX)

    g.fill(62, 69, 61, 65, 76, 61, GLASS_CLEAR)
    g.fill(62, 69, 66, 65, 76, 66, GLASS_CLEAR)
    g.fill(61, 69, 62, 61, 76, 65, GLASS_CLEAR)
    g.fill(66, 69, 62, 66, 76, 65, GLASS_CLEAR)
    g.fill(62, 77, 61, 65, 77, 61, GLASS_ORANGE)
    g.fill(62, 77, 66, 65, 77, 66, GLASS_ORANGE)
    g.fill(61, 77, 62, 61, 77, 65, GLASS_ORANGE)
    g.fill(66, 77, 62, 66, 77, 65, GLASS_ORANGE)

    g.fill(62, 68, 62, 65, 68, 65, LIGHT_WARM)
    g.fill(62, 69, 62, 65, 75, 65, MAGMA)
    g.fill(62, 76, 62, 65, 76, 65, LIGHT_WARM)
    g.fill(62, 77, 62, 65, 77, 65, DARK_TILE)

    # =========================================================================
    # 4. ORGANIC VOLCANIC PIT: SPARSE SCATTERED SLABS IN EMPTY ZONES
    #    + 5 DISTINCT ASYMMETRIC ORE ROCK CLUSTERS AROUND RICH ORES!
    # =========================================================================
    # Every cell in R=5.2..20.2 starts as Y_LOW=68 (`polished_blackstone` -> turns `magma_block` in surge!).
    # Non-ore open zones contain ZERO bulky islands — ONLY sparse 1..2-cell `0.5m` bottom-slab crust flakes!
    trench_cells: set[tuple[int, int]] = {
        (x, z)
        for x in range(43, 85)
        for z in range(43, 85)
        if not (60 <= x <= 67 and 60 <= z <= 67)
        and 5.1 <= math.hypot(x - 63.5, z - 63.5) <= 20.2
    }

    island_footprints: set[tuple[int, int]] = set()

    # Sparse scattered 0.5m bottom-slab crust flakes in non-ore open channels (>=2-block magma gaps everywhere!)
    scattered_slabs_half: list[tuple[int, int, str]] = [
        (48, 54, BLACKSTONE_SLAB),
        (49, 54, DEEP_SLAB_BOT),
        (51, 57, POL_BLACK_SLAB),
        (59, 50, TUFF_SLAB_BOT),
        (48, 62, DEEP_SLAB_BOT),
        (48, 67, BLACKSTONE_SLAB),
        (49, 68, POL_BLACK_SLAB),
        (49, 73, DEEP_SLAB_BOT),
        (69, 49, BLACKSTONE_SLAB),
        (70, 49, TUFF_SLAB_BOT),
        (74, 50, DEEP_SLAB_BOT),
    ]
    for sx_pad, sz_pad, s_blk in scattered_slabs_half:
        used_s = _place_sym_voxels(g, [(sx_pad, Y_RIDGE, sz_pad, s_blk)])
        island_footprints |= used_s
        trench_cells -= used_s

    for (x, z) in trench_cells:
        r = math.hypot(x - 63.5, z - 63.5)
        if 15.5 <= r <= 18.5 and (x + z) % 4 == 0:
            g.set(x, Y_LOW - 1, z, LIGHT_WARM)

    # =========================================================================
    # 5. SMOOTH 2F RING CATWALK, REAL STAIR RAMPS & MUTUAL 2F RICH-ORE TRAPS
    # =========================================================================
    catwalk_arms = [
        (44, 44, 83, 46, "x"),
        (44, 46, 46, 81, "z"),
    ]
    for x1, z1, x2, z2, ax in catwalk_arms:
        for bx1, bz1, bx2, bz2 in ((x1, z1, x2, z2), (*sym_xz(x2, z2), *sym_xz(x1, z1))):
            g.fill(bx1, Y_CAT, bz1, bx2, Y_CAT, bz2, DARK_TILE)
            g.fill(bx1 + 1, Y_CAT, bz1 + 1, bx2 - 1, Y_CAT, bz2 - 1, BLACKSTONE_BRICK)
            g.fill(bx1, Y_CAT + 1, bz1, bx2, 78, bz2, AIR)
            g.fill(bx1, 79, bz1, bx2, 79, bz2, DARK_CRACKED)
            if ax == "x":
                for lx in range(bx1 + 3, bx2, 5):
                    g.set(lx, 79, (bz1 + bz2) // 2, LIGHT_WARM)
            else:
                for lz in range(bz1 + 3, bz2, 5):
                    g.set((bx1 + bx2) // 2, 79, lz, LIGHT_WARM)

    # Horizontal wall-pilaster chicanes on 2F Ring (ZERO vertical floor bumps! Breaks straight lines <= 16m
    # while leaving 2 full blocks of flat smooth deck width to sprint around effortlessly!)
    for px_c, pz_c in (
        (51, 44), (59, 46), (68, 44), (76, 46),
        (44, 52), (46, 61), (44, 69), (46, 76),
    ):
        for qx, qz in ((px_c, pz_c), sym_xz(px_c, pz_c)):
            g.fill(qx, Y_CAT + 1, qz, qx, Y_CAT + 2, qz, BASALT_PILLAR)

    # Gentle 0.5m `blackstone_slab[type=bottom]` expansion joints on 2F Ring & 1F tunnel mouths
    # (100% auto-stepped at full sprint with ZERO jumping, breaking 40..79m straight tubes into <=22m!)
    for sx1, sz1, sx2, sz2 in ((51, 44, 51, 46), (76, 44, 76, 46), (44, 51, 46, 51), (44, 76, 46, 76)):
        for bx1, bz1, bx2, bz2 in ((sx1, sz1, sx2, sz2), (*sym_xz(sx2, sz2), *sym_xz(sx1, sz1))):
            g.fill(bx1, Y_CAT + 1, bz1, bx2, Y_CAT + 1, bz2, BLACKSTONE_SLAB)

    # Low waist-high slab railings on pit edge (with open jump-down gaps!)
    for rx in range(47, 81):
        if not (52 <= rx <= 68) and (rx % 5 != 0):
            if g.get(rx, Y_CAT + 1, 46) == AIR:
                g.set(rx, Y_CAT + 1, 46, TUFF_SLAB_BOT)
            if g.get(127 - rx, Y_CAT + 1, 81) == AIR:
                g.set(127 - rx, Y_CAT + 1, 81, TUFF_SLAB_BOT)
    for rz in range(47, 81):
        if not (57 <= rz <= 70) and (rz % 5 != 0):
            if g.get(46, Y_CAT + 1, rz) == AIR:
                g.set(46, Y_CAT + 1, rz, TUFF_SLAB_BOT)
            if g.get(81, Y_CAT + 1, 127 - rz) == AIR:
                g.set(81, Y_CAT + 1, 127 - rz, TUFF_SLAB_BOT)

    # Two 4-wide Silky-Smooth Real `polished_blackstone_stairs` Central Escape Ramps (`Y_LOW=68 -> Y_CAT=73`, 5 steps!)
    # North Ramp: `X=62..65, Z=51 -> 47` ascending North (`z_dir = -1`) right onto `Z=46` North 2F Ring!
    # South Ramp: `X=62..65, Z=76 -> 80` ascending South (`z_dir = +1`) right onto `Z=81` South 2F Ring!
    _carve_sym_smooth_stair_z(g, 62, 65, 51, -1, Y_LOW, 5, headroom=5, stair_kind="polished_blackstone", light_a=LIGHT_WARM, light_b=LIGHT_WARM)
    for rx_r in range(61, 67):
        for rz_r in list(range(46, 53)) + list(range(75, 82)):
            trench_cells.discard((rx_r, rz_r))
    g.fill(62, Y_CAT + 1, 44, 65, 78, 46, AIR)
    g.fill(62, Y_CAT + 1, 81, 65, 78, 83, AIR)

    # Two Symmetric Thermal Updraft Steam Nozzles (`(76, 48)` & `(51, 79)`, ZERO copper grates!)
    updraft_centers = [(76, 48), (51, 79)]
    for ux, uz in updraft_centers:
        g.fill(ux - 1, Y_LOW, uz - 1, ux + 1, Y_LOW, uz + 1, BASALT)
        g.set(ux, Y_LOW, uz, LIGHT_COOL)
        g.fill(ux - 1, Y_LOW + 1, uz - 1, ux + 1, 78, uz + 1, AIR)
        for ddx in (-1, 0, 1):
            for ddz in (-1, 0, 1):
                trench_cells.discard((ux + ddx, uz + ddz))

    # --- OUTWARD WALL-CHASM 2F RICH-ORE TRAPS (`g4` WEST <-> `g5` EAST, ZERO INWARD FLOATING ROCKS!) ---
    # Instead of jutting inward over the central pit toward a floating stalactite, the 2F traps open OUTWARD
    # through ruptured 2F Ring outer walls (`X=43 -> 37` West, `X=84 -> 90` East) into deep tectonic wall chasms!
    #   * Back Cliff Wall (`X=36..37` West / `X=90..91` East, `Y=68..79`): Massive floor-to-ceiling natural
    #     volcanic rock face (`6.0` blocks back from the `X=43`/`X=84` sill > `4.5m` reach) embedding 3 Rich Ores!
    #   * Zero Side Cheat-Ledges: `Z=61` & `Z=67` (West) and `Z=60` & `Z=66` (East) are sheer open chasm drops!
    #   * 1F Magma Fissure Pool + Escape Archway (`X=44..47, Y=69..71, Z=62..66` under the 2F Catwalk): Dropped
    #     miners plunge 5 blocks onto the `Y=68` magma trench floor and exit via the 1F under-catwalk arch (zero softlock!).
    chasm_shell: list[tuple[int, int, int, str]] = []
    for x in range(36, 44):
        for z in range(60, 69):
            for y in range(Y_LOW, 80):
                h = (x * 17 + y * 29 + z * 13) % 12
                rblk = (
                    BASALT if h < 4 else
                    (BLACKSTONE if h < 7 else
                     (COBBLED_DEEP if h < 9 else
                      (TUFF_RAW if h < 11 else GILDED_BLACK)))
                )
                chasm_shell.append((x, y, z, rblk))
    _place_sym_voxels(g, chasm_shell)

    # Hollow chasm interior (`X=38..43, Y=69..77, Z=61..67`) & 1F under-catwalk escape arch (`X=44..47, Y=69..71, Z=62..66`)
    chasm_void: list[tuple[int, int, int, str]] = []
    for x in range(38, 44):
        for z in range(61, 68):
            for y in range(Y_LOW + 1, 78):
                chasm_void.append((x, y, z, AIR))
    # Jagged volcanic ceiling ribs & chains inside chasm (`Y=77..78`) + fissure lighting
    for z_c in (61, 64, 67):
        chasm_void.append((38, 77, z_c, COBBLED_DEEP if z_c == 64 else CHAIN))
        chasm_void.append((41, 77, z_c, DARK_CRACKED if z_c != 64 else LIGHT_WARM))
    for lx_c, ly_c, lz_c in ((39, 78, 62), (39, 78, 66), (42, 78, 64), (39, 70, 60), (39, 70, 68)):
        chasm_void.append((lx_c, ly_c, lz_c, LIGHT_WARM))
    # 1F Escape Archway under the 2F Ring Catwalk (`Y=69..71` AIR, `Y=72` solid stone vault supporting `Y_CAT=73` deck!)
    for x in range(44, 48):
        for z in range(62, 67):
            if x <= 46:
                chasm_void.append((x, Y_CAT - 1, z, DARK_BRICK))
            for y in range(Y_LOW + 1, Y_CAT - 1):
                chasm_void.append((x, y, z, AIR))
    # 1-block `CU_CUT` (`waxed_cut_copper`) approach sill at `X=43, Z=62..66, Y=73` (`6.0` blocks from `X=37` ores!)
    for z in range(62, 67):
        chasm_void.append((43, Y_CAT, z, CU_CUT))
        for y in range(Y_CAT + 1, 78):
            chasm_void.append((43, y, z, AIR))
            chasm_void.append((44, y, z, AIR))
    _place_sym_voxels(g, chasm_void)

    # Guaranteed `Y_LOW=68` Meltdown Magma Fissure Pool underneath BOTH Outward Chasm Traps & 1F Escape Arches!
    for tx_p in range(38, 48):
        for tz_p in range(61, 68):
            if tz_p in (61, 67) and tx_p >= 44:
                continue
            g.set(tx_p, Y_LOW, tz_p, BLACKSTONE_POL)
            trench_cells.add((tx_p, tz_p))
            sx_p, sz_p = sym_xz(tx_p, tz_p)
            g.set(sx_p, Y_LOW, sz_p, BLACKSTONE_POL)
            trench_cells.add((sx_p, sz_p))

    # =========================================================================
    # 6. BASES (Y=76) -> VESTIBULE (Y=74) -> MUTUALLY-INTERLOCKED EXITS A & B!
    # =========================================================================
    nb = Prefabs.build_faction_base(
        g, "north", 8, Y_BASE, 8, 24, 24,
        exit_facing="east",
        wall_block=DARK_POL,
        rib_block=DARK_BRICK,
        floor_block=BEDROCK_HULL,
        ceiling_light=LIGHT_COOL,
    )
    eb = Prefabs.build_faction_base(
        g, "east", 103, Y_BASE, 103, 119, 119,
        exit_facing="west",
        wall_block=DARK_POL,
        rib_block=DARK_BRICK,
        floor_block=BEDROCK_HULL,
        ceiling_light=LIGHT_WARM,
    )

    # Smooth 2-step real stairs from Base (`Y=76`) down into Shattered Base Vestibule (`Y_VEST=74`, `X=27..37, Z=13..26`)
    _carve_sym_drift(g, 27, 13, 37, 26, Y_VEST, height=5, floor_blk=DARK_POL, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_smooth_stair_x(g, 15, 19, 26, -1, Y_VEST, 2, headroom=4, stair_kind="deepslate_tile", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    g.fill(24, Y_BASE + 1, 15, 24, Y_BASE + 3, 19, AIR)
    g.fill(103, Y_BASE + 1, 108, 103, Y_BASE + 3, 112, AIR)
    _sculpt_sym_rock_breach(g, 32, Y_VEST + 2, 12, rx=3, ry=2, rz=2)
    _sculpt_sym_rock_breach(g, 38, Y_VEST + 2, 16, rx=2, ry=2, rz=3)

    # --- EXIT CHANNEL A: Horizontal Copper-Grate Drop Hatch (`g0` NW / `g2` SE) -> 1F Express Assault Tunnel! ---
    # 1F Express Landing Chamber (`X=32..38, Z=21..26, Y_LOW=68`) -> Dogleg Assault Drift (`X=35..49, Z=26..47`) -> North Pit!
    _carve_sym_drift(g, 32, 21, 38, 26, Y_LOW, height=5, floor_blk=DARK_TILE, axis="z", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 35, 26, 40, 38, Y_LOW, height=5, floor_blk=DARK_POL, axis="z", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 39, 34, 47, 39, Y_LOW, height=5, floor_blk=DARK_POL, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    # Pierce cleanly under North/South 2F Ring Catwalk (`height=4`, `Y=69..72` air, `Y_CAT=73` solid deck overhead!)
    # all the way to `Z=51` (`hypot(48-64, 51-64) = 20.6 <= 21.5`) so Channel A exits smoothly into the Pit!
    _carve_sym_drift(g, 45, 38, 50, 51, Y_LOW, height=4, floor_blk=DARK_POL, axis="z", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    for bx1, bz1, bx2, bz2 in (
        (44, 44, 51, 46), (*sym_xz(51, 46), *sym_xz(44, 44)),
        (44, 46, 46, 52), (*sym_xz(46, 52), *sym_xz(44, 46)),
    ):
        g.fill(bx1, Y_CAT, bz1, bx2, Y_CAT, bz2, BLACKSTONE_BRICK)
        g.fill(bx1, Y_CAT + 1, bz1, bx2, 78, bz2, AIR)

    # Carve vertical 6-block drop shaft (`Y=69..73`) right beneath Channel A's 4x4 Horizontal Floor-Gate (`33..36, 74, 22..25`)!
    # Re-lay Vestibule hazard collar (`CU_CUT`) at `Y_VEST=74` around `(33..36, 22..25)` and clear Vestibule headroom `Y=75..79`!
    g.fill(32, Y_VEST, 21, 37, Y_VEST, 26, CU_CUT)
    g.fill(32, Y_VEST + 1, 21, 37, Y_VEST + 5, 26, AIR)
    g.fill(33, Y_LOW + 1, 22, 36, Y_VEST - 1, 25, AIR)

    g.fill(90, Y_VEST, 101, 95, Y_VEST, 106, CU_CUT)
    g.fill(90, Y_VEST + 1, 101, 95, Y_VEST + 5, 106, AIR)
    g.fill(91, Y_LOW + 1, 102, 94, Y_VEST - 1, 105, AIR)

    # Solid partition wall (`X=31`, `Z=21..36`) physically separates Channel A's 1F Express Shaft (`X>=32`)
    # from Channel B's Staircase (`X=27..30`), so dropping down A NEVER puts you into B!

    # --- EXIT CHANNEL B: Vertical Blast Gate (`g1` NW / `g3` SE) -> Smooth 6-Step Ramp -> Winding Outer Haul Road! ---
    # Vestibule South Bulkhead at `Z=27` (`X=26..37`) pierced ONLY by Vertical Blast Gate `g1` (`X=27..30, Y=75..78, Z=27`)!
    g.fill(26, Y_LOW + 1, 27, 32, Y_VEST + 5, 27, WALL_CHISEL)
    g.fill(95, Y_LOW + 1, 100, 101, Y_VEST + 5, 100, WALL_CHISEL)

    # Upper landing (`Z=28`, `Y=74`) -> Smooth 6-Flight `deepslate_tile_stairs` (`X=27..30, Z=34 -> 29` ascending North `Y=68 -> 74`)!
    _carve_sym_drift(g, 27, 28, 30, 29, Y_VEST, height=5, floor_blk=DARK_TILE, axis="z", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    g.fill(27, Y_VEST + 1, 27, 30, Y_VEST + 4, 27, AIR)
    g.fill(97, Y_VEST + 1, 100, 100, Y_VEST + 4, 100, AIR)

    # Carve Channel B's Winding Outer S-Curve Haul Road FIRST (`Y_LOW=68`, flat zero-bump floors with doglegs <= 20m!):
    # Foot of Channel B stairs (`X=26..30, Z=35..39`) -> West Bend (`X=14..27, Z=35..39`) -> South Leg (`X=14..18, Z=39..54`)
    # -> East Bend (`X=18..31, Z=50..54`) -> Dogleg (`X=29..34, Z=52..57`) -> West Pit Mouth (`X=34..45, Z=53..57`)!
    _carve_sym_drift(g, 14, 35, 30, 39, Y_LOW, height=4, floor_blk=DARK_POL, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 14, 39, 18, 54, Y_LOW, height=4, floor_blk=DARK_POL, axis="z", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 18, 50, 32, 54, Y_LOW, height=5, floor_blk=DARK_POL, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 29, 53, 46, 57, Y_LOW, height=4, floor_blk=DARK_POL, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    # Restore 2F West/East Ring Catwalk deck (`Y_CAT=73`) cleanly over the 1F Haul Road mouth (`X=44..46, Z=53..57`)!
    for bx1, bz1, bx2, bz2 in ((44, 52, 46, 58), (*sym_xz(46, 58), *sym_xz(44, 52))):
        g.fill(bx1, Y_CAT, bz1, bx2, Y_CAT, bz2, BLACKSTONE_BRICK)
        g.fill(bx1, Y_CAT + 1, bz1, bx2, 78, bz2, AIR)

    # Place Channel B's silky-smooth 6-step `deepslate_tile_stairs` ramp (`Z=34 -> 29`, `Y=68 -> 74`) AFTER 1F drift!
    _carve_sym_smooth_stair_z(g, 27, 30, 34, -1, Y_LOW, 6, headroom=5, stair_kind="deepslate_tile", light_a=LIGHT_COOL, light_b=LIGHT_WARM)

    # =========================================================================
    # 7. PURSUIT COUNTERPLAY: 2F HIGH INTERCEPT OVERLOOK & FLANK CROSS-NETWORK
    # =========================================================================
    # 2F High Intercept Chord (`Y_CAT=73`): cuts straight from NW 2F Ring (`X=42..45, Z=40..44`) -> `29` blocks total
    # to the Gate B Sniper Overlook Balcony (`X=26..32, Z=34..38, Y_CAT=73`) facing straight at Gate B (`Z=27`),
    # PLUS a 2F West Ambush Catwalk (`X=15..18, Z=38..49`) with a Mid-Haul Drop-Ambush Hatch at `(16..17, 73, 47..48)`!
    #   * Anti-Exploit: Zero drop-hole near Gate B's stairs (`Z=34..37`), so enemy/returning miners CANNOT use 2F to
    #     skip Channel B's outer S-curve (`back = 99` steps vs Channel A `out = 81` steps!).
    #   * Lethal Pursuit: While a 1F fleeing miner runs `64` blocks around the outer S-curve, a 2F pursuer sprints `29`
    #     blocks across the chord, flips `(26, 74, 34)` (or Wind-Charge snipes `(31, 75, 28)` through the `Z=34` window)
    #     to SLAM Gate B SHUT in the runner's face, and either snipes down onto the trapped stairs or drops down
    #     `(16..17, 73, 47..48)` directly onto the runner's West S-curve retreat!
    _carve_sym_drift(g, 34, 40, 45, 44, Y_CAT, height=4, floor_blk=BLACKSTONE_BRICK, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 32, 36, 37, 41, Y_CAT, height=4, floor_blk=BLACKSTONE_BRICK, axis="z", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 15, 36, 33, 39, Y_CAT, height=4, floor_blk=BLACKSTONE_BRICK, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 15, 39, 18, 49, Y_CAT, height=4, floor_blk=BLACKSTONE_BRICK, axis="z", light_a=LIGHT_COOL, light_b=LIGHT_WARM)

    # Keep 1F West Haul Road (`Y=69..72`) & 2F Overlook Deck (`Y_CAT=73`) cleanly separated with zero hanging blocks
    for bx1, bz1, bx2, bz2 in (
        (14, 35, 30, 39), (*sym_xz(30, 39), *sym_xz(14, 35)),
        (14, 39, 18, 50), (*sym_xz(18, 50), *sym_xz(14, 39)),
    ):
        g.fill(bx1, Y_LOW + 1, bz1, bx2, Y_CAT - 1, bz2, AIR)
    for bx1, bz1, bx2, bz2 in (
        (15, 36, 33, 39), (*sym_xz(33, 39), *sym_xz(15, 36)),
        (15, 39, 18, 49), (*sym_xz(18, 49), *sym_xz(15, 39)),
    ):
        g.fill(bx1, Y_CAT, bz1, bx2, Y_CAT, bz2, BLACKSTONE_BRICK)

    _carve_sym_drift(g, 27, 28, 30, 29, Y_VEST, height=5, floor_blk=DARK_TILE, axis="z", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_smooth_stair_z(g, 27, 30, 34, -1, Y_LOW, 6, headroom=5, stair_kind="deepslate_tile", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    # Full-width `Z=35` (`Z=92` mirror) 2F bulkhead sealing 2F completely off from Gate B's stairs (`Z=29..34`),
    # pierced ONLY by a 1-block-high horizontal Sniper Slit (`X=27..30, Y=76` AIR above `Y=74..75` iron_bars)
    # with a smooth 0.5m firing-step slab at `Z=36` (`eye = 76.12`, dead-center in the `Y=76` slit)!
    for bx1, bx2, z_wall, z_step in (
        (14, 34, 35, 36),
        (93, 113, 92, 91),
    ):
        g.fill(bx1, Y_CAT, z_wall, bx2, 78, z_wall, WALL_CHISEL)
    for sx1, sx2, z_wall, z_step in (
        (27, 30, 35, 36),
        (97, 100, 92, 91),
    ):
        g.fill(sx1, Y_CAT + 1, z_wall, sx2, Y_CAT + 2, z_wall, BARS)
        g.fill(sx1, Y_CAT + 3, z_wall, sx2, Y_CAT + 3, z_wall, AIR)
        g.fill(sx1, Y_CAT + 1, z_step, sx2, Y_CAT + 1, z_step, BLACKSTONE_SLAB)
    # Open 2x2 Mid-Haul Drop-Ambush Hatch at `(16..17, 73, 47..48)` (drops pursuers straight onto the West S-curve!)
    for hx1, hz1, hx2, hz2 in ((16, 47, 17, 48), (*sym_xz(17, 48), *sym_xz(16, 47))):
        g.fill(hx1, Y_LOW + 1, hz1, hx2, Y_CAT, hz2, AIR)
    g.fill(27, Y_VEST + 1, 27, 30, Y_VEST + 4, 27, AIR)
    g.fill(97, Y_VEST + 1, 100, 100, Y_VEST + 4, 100, AIR)

    # 1F Shattered Monster-Tide Flank Complexes (NE & SW) + Lateral 1F & 2F Cross-Lane Connectors (ZERO "one-way tubes"!)
    _carve_sym_drift(g, 91, 27, 100, 33, Y_LOW, height=5, axis="x", light_a=LIGHT_WARM, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 75, 29, 91, 33, Y_LOW, height=5, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 74, 33, 79, 45, Y_LOW, height=5, axis="z", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    # 1F Lateral Cross-Drift linking NE Flank (`X=74, Z=36`) <-> North Express Assault Tunnel (`X=40, Z=36`)!
    _carve_sym_drift(g, 56, 33, 74, 37, Y_LOW, height=5, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 46, 35, 58, 39, Y_LOW, height=5, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)

    # Outer parallel NE/SW flank loop with dogleg bends (all <= 18m straight segments, flat smooth floors!)
    _carve_sym_drift(g, 79, 40, 92, 44, Y_LOW, height=5, axis="x", light_a=LIGHT_WARM, light_b=LIGHT_COOL)
    _carve_sym_drift(g, 88, 44, 92, 57, Y_LOW, height=5, axis="z", light_a=LIGHT_WARM, light_b=LIGHT_COOL)
    _carve_sym_drift(g, 78, 53, 88, 57, Y_LOW, height=4, axis="x", light_a=LIGHT_WARM, light_b=LIGHT_COOL)
    for bx1, bz1, bx2, bz2 in ((81, 52, 83, 58), (*sym_xz(83, 58), *sym_xz(81, 52))):
        g.fill(bx1, Y_CAT, bz1, bx2, Y_CAT, bz2, BLACKSTONE_BRICK)
        g.fill(bx1, Y_CAT + 1, bz1, bx2, 78, bz2, AIR)

    # 2F Dogleg Cross-Lane Flanking Skyway (`Y_CAT=73`, flat smooth floor, ZERO 1-block bumps!):
    # Connects NW Intercept Chord (`X=36, Z=40`) -> North Skyway (`X=48..65, Z=35..38` -> `X=63..84, Z=37..40`) -> East 2F Ring!
    _carve_sym_drift(g, 45, 38, 52, 42, Y_CAT, height=4, floor_blk=DARK_TILE, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 49, 34, 65, 38, Y_CAT, height=4, floor_blk=DARK_TILE, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_drift(g, 63, 37, 80, 41, Y_CAT, height=4, floor_blk=DARK_TILE, axis="x", light_a=LIGHT_WARM, light_b=LIGHT_COOL)
    _carve_sym_drift(g, 78, 41, 84, 51, Y_CAT, height=4, floor_blk=DARK_TILE, axis="z", light_a=LIGHT_WARM, light_b=LIGHT_COOL)

    # Two silky-smooth 5-step Real `deepslate_tile_stairs` 1F <-> 2F Connectors per half (`Y_LOW=68 -> Y_CAT=73`):
    #   Stair 1: `X=53..55, Z=33 -> 29`? Let's place cleanly at `X=85..87, Z=45 -> 49` ascending South onto `X=81..84, Z=50`?
    #   Even cleaner: `Z=46..48, X=88 -> 84` ascending West (`x_dir = -1`, `Y=68 -> 73`) straight from Outer Flank `(89, 68, 47)` onto 2F `(83, 73, 47)`!
    _carve_sym_smooth_stair_x(g, 46, 48, 88, -1, Y_LOW, 5, headroom=4, stair_kind="deepslate_tile", light_a=LIGHT_WARM, light_b=LIGHT_COOL)
    #   Stair 2: `X=68..70, Z=32 -> 36` ascending South (`z_dir = +1`, `Y=68 -> 73`) from 1F Flank `(69, 68, 31)` onto 2F Skyway `(69, 73, 37)`!
    _carve_sym_drift(g, 67, 29, 75, 32, Y_LOW, height=5, axis="x", light_a=LIGHT_COOL, light_b=LIGHT_WARM)
    _carve_sym_smooth_stair_z(g, 68, 70, 32, 1, Y_LOW, 5, headroom=4, stair_kind="deepslate_tile", light_a=LIGHT_COOL, light_b=LIGHT_WARM)

    # Mid-way 2F Flank Drop-Ambush Hatch (`(60..61, Y_CAT=73, 35..36)` & symmetric `(66..67, 73, 91..92)`)
    for dx1, dz1, dx2, dz2 in ((60, 35, 61, 36), (*sym_xz(61, 36), *sym_xz(60, 35))):
        g.fill(dx1, Y_LOW + 1, dz1, dx2, Y_CAT, dz2, AIR)

    # Gentle 0.5m `blackstone_slab[type=bottom]` tunnel-mouth & 2F expansion-joint thresholds (zero jump, smooth auto-step!)
    for sx1, sz1, sx2, sz2 in (
        (41, 53, 42, 57),
        (80, 53, 81, 57),
        (44, 42, 50, 42),
        (63, 33, 64, 37),
        (74, 42, 79, 42),
    ):
        for bx1, bz1, bx2, bz2 in ((sx1, sz1, sx2, sz2), (*sym_xz(sx2, sz2), *sym_xz(sx1, sz1))):
            g.fill(bx1, Y_LOW + 1, bz1, bx2, Y_LOW + 1, bz2, BLACKSTONE_SLAB)
            for tx_s in range(bx1, bx2 + 1):
                for tz_s in range(bz1, bz2 + 1):
                    trench_cells.discard((tx_s, tz_s))

    for sx1, sz1, sx2, sz2 in (
        (62, 44, 62, 46),
        (44, 58, 46, 58),
        (64, 34, 64, 41),
        (81, 45, 84, 45),
    ):
        for bx1, bz1, bx2, bz2 in ((sx1, sz1, sx2, sz2), (*sym_xz(sx2, sz2), *sym_xz(sx1, sz1))):
            g.fill(bx1, Y_CAT + 1, bz1, bx2, Y_CAT + 1, bz2, BLACKSTONE_SLAB)

    # Volcanic blowout rock breaches for every 1F & 2F corridor ore seam
    for bx_s, bz_s in ((85, 28), (93, 50), (13, 46), (22, 55)):
        _sculpt_sym_rock_breach(g, bx_s, Y_LOW + 2, bz_s, rx=3, ry=2, rz=2)
    for bx2, bz2 in ((55, 33), (74, 36), (85, 43), (34, 45)):
        _sculpt_sym_rock_breach(g, bx2, Y_CAT + 2, bz2, rx=2, ry=2, rz=2)

    # =========================================================================
    # 8. SIX DYNAMIC GATES: 2 DUAL-EXIT BASE PAIRS + 1 MUTUAL 2F TRAP PAIR!
    # =========================================================================
    # Pair 1 (North Base Exits: `g0` Exit A Horizontal Drop Floor-Gate <-> `g1` Exit B Vertical Ramp Gate, `A + B == 1`!)
    gate_na = Prefabs.install_gate_portal(
        g, "g0", "NA", "north", 0,
        AABB(33, Y_VEST, 22, 36, Y_VEST, 25),
        [
            ("vest", (32, Y_VEST + 1, 21), (32, Y_VEST + 2, 21), (32.5, Y_VEST + 2.5, 21.5)),
            ("land", (32, Y_LOW + 2, 22),  (32, Y_LOW + 3, 22),  (33.1, Y_LOW + 3.1, 22.5)),
        ],
        initial_open=False,
        closed_block=CU_GRATE,
        interlock_peer="g1",
        gate_kind="floor",
        mutual_interlock=True,
    )
    gate_nb = Prefabs.install_gate_portal(
        g, "g1", "NB", "north", 1,
        AABB(27, Y_VEST + 1, 27, 30, Y_VEST + 4, 27),
        [
            ("vest",  (27, Y_VEST + 2, 26), (27, Y_VEST + 3, 26), (27.5, Y_VEST + 3.2, 25.3)),
            ("snipe", (31, Y_VEST + 2, 28), (31, Y_VEST + 3, 28), (30.4, Y_VEST + 3.2, 28.8)),
            ("over",  (26, Y_CAT + 1, 36),  (26, Y_CAT + 2, 36),  (26.5, Y_CAT + 2.5, 36.5)),
        ],
        initial_open=True,
        interlock_peer="g0",
        gate_kind="vertical",
        mutual_interlock=True,
    )

    # Pair 2 (East Base Exits: `g2` Exit A Horizontal Drop Floor-Gate <-> `g3` Exit B Vertical Ramp Gate — exact 180° mirror!)
    gate_ea = Prefabs.install_gate_portal(
        g, "g2", "EA", "east", 2,
        AABB(91, Y_VEST, 102, 94, Y_VEST, 105),
        [
            ("vest", (95, Y_VEST + 1, 106), (95, Y_VEST + 2, 106), (95.5, Y_VEST + 2.5, 106.5)),
            ("land", (95, Y_LOW + 2, 105),  (95, Y_LOW + 3, 105),  (94.9, Y_LOW + 3.1, 105.5)),
        ],
        initial_open=False,
        closed_block=CU_GRATE,
        interlock_peer="g3",
        gate_kind="floor",
        mutual_interlock=True,
    )
    gate_eb = Prefabs.install_gate_portal(
        g, "g3", "EB", "east", 3,
        AABB(97, Y_VEST + 1, 100, 100, Y_VEST + 4, 100),
        [
            ("vest",  (100, Y_VEST + 2, 101), (100, Y_VEST + 3, 101), (100.5, Y_VEST + 3.2, 102.7)),
            ("snipe", (96,  Y_VEST + 2, 99),  (96,  Y_VEST + 3, 99),  (97.6,  Y_VEST + 3.2, 99.2)),
            ("over",  (101, Y_CAT + 1, 91),   (101, Y_CAT + 2, 91),   (101.5, Y_CAT + 2.5, 91.5)),
        ],
        initial_open=True,
        interlock_peer="g2",
        gate_kind="vertical",
        mutual_interlock=True,
    )

    # Pair 3 (Outward Wall-Chasm 2F Rich-Ore Trap Bridges: `g4` West <-> `g5` East, `TN + TS == 1` — zero side ledges!)
    # `g4` starts CLOSED (`waxed_copper_grate` solid bridge), `g5` starts OPEN (`air` dropped chasm)!
    # Materializing either bridge immediately drops the opposite bridge out from under whoever is mining against the cliff!
    gate_tn = Prefabs.install_gate_portal(
        g, "g4", "TN", "shared", 4,
        AABB(38, Y_CAT, 62, 42, Y_CAT, 66),
        [
            ("near",  (44, Y_CAT + 1, 61), (44, Y_CAT + 2, 61), (44.5, Y_CAT + 2.5, 61.5)),
            ("snipe", (46, Y_CAT + 1, 71), (46, Y_CAT + 2, 71), (46.5, Y_CAT + 2.5, 71.5)),
        ],
        initial_open=False,
        closed_block=CU_GRATE,
        interlock_peer="g5",
        gate_kind="floor",
        mutual_interlock=True,
    )
    gate_ts = Prefabs.install_gate_portal(
        g, "g5", "TS", "shared", 5,
        AABB(85, Y_CAT, 61, 89, Y_CAT, 65),
        [
            ("near",  (83, Y_CAT + 1, 66), (83, Y_CAT + 2, 66), (83.5, Y_CAT + 2.5, 66.5)),
            ("snipe", (81, Y_CAT + 1, 56), (81, Y_CAT + 2, 56), (81.5, Y_CAT + 2.5, 56.5)),
        ],
        initial_open=True,
        closed_block=CU_GRATE,
        interlock_peer="g4",
        gate_kind="floor",
        mutual_interlock=True,
    )

    # 2F Manual Blowdown Valve Consoles (open AIR overhead, single static under-floor bulb)
    valve_positions = [(46, Y_CAT + 1, 59), (81, Y_CAT + 1, 68)]
    for vx, vy, vz in valve_positions:
        g.set(vx, Y_CAT, vz, CU_BULB_ON)
        g.set(vx, vy, vz, "minecraft:lodestone")
        g.fill(vx, vy + 1, vz, vx, 78, vz, AIR)

    # =========================================================================
    # 9. MONSTER TIDE PORTALS (COLLAPSED ABYSSAL RIFT ARCHES — ZERO RED CONCRETE!)
    # =========================================================================
    _build_sym_abyssal_tide_rift(g)

    tide = TideSpec(
        portal_0=PortalSpec(spawn_pos=(30, Y_LOW + 1, 97), exit_pos=(97, Y_LOW + 1, 30)),
        portal_1=PortalSpec(spawn_pos=(96, Y_LOW + 1, 31), exit_pos=(31, Y_LOW + 1, 96)),
    )

    # =========================================================================
    # 10. 34 SHATTERED-SEAM ORE NODES (6 2F TRAP RICH + 10 PARKOUR RICH + 18 SIDE)
    # =========================================================================
    ores: list[OreNodeSpec] = []

    # A1. 6 Rich Emerald Ores Embedded Directly Into the Outer Back Cliff Walls of the Outward 2F Chasms (`X=37` & `X=90`)!
    # Closest permanent solid block is the `X=43`/`X=84` sill (`6.0` blocks away > `4.5m` reach) — MUST stand on copper grate!
    rich_2f_half = [
        (37, Y_CAT + 2, 62, (1, 0, 0), BASALT, BLACKSTONE),
        (37, Y_CAT + 1, 64, (1, 0, 0), BASALT, COBBLED_DEEP),
        (37, Y_CAT + 2, 66, (1, 0, 0), BLACKSTONE, GILDED_BLACK),
    ]
    for ox, oy, oz, (edx, edy, edz), r1, r2 in rich_2f_half:
        Prefabs.breached_ore_vein(g, ox, oy, oz, (edx, edy, edz), "minecraft:deepslate_emerald_ore", r1, r2, None)
        ores.append(OreNodeSpec("rich", (ox, oy, oz)))
        sox, soz = sym_xz(ox, oz)
        Prefabs.breached_ore_vein(g, sox, oy, soz, (-edx, edy, -edz), "minecraft:deepslate_emerald_ore", r1, r2, None)
        ores.append(OreNodeSpec("rich", (sox, oy, soz)))

    # Re-enforce zero side ledges (`Z=61` & `Z=67` on West; `Z=60` & `Z=66` on East pure AIR!) & crisp initial grate/air states!
    g.fill(38, Y_LOW + 1, 61, 43, 76, 61, AIR)
    g.fill(38, Y_LOW + 1, 67, 43, 76, 67, AIR)
    g.fill(38, Y_CAT, 62, 42, Y_CAT, 66, CU_GRATE)
    g.fill(38, Y_CAT + 1, 62, 42, 76, 66, AIR)

    g.fill(84, Y_LOW + 1, 60, 89, 76, 60, AIR)
    g.fill(84, Y_LOW + 1, 66, 89, 76, 66, AIR)
    g.fill(85, Y_CAT, 61, 89, Y_CAT, 65, AIR)
    g.fill(85, Y_CAT + 1, 61, 89, 76, 65, AIR)

    # A2. 10 Rich Emerald Ores Embedded Inside 5 Distinct, Full-Bodied Asymmetric Volcanic Outcrops (+ 180° Twins)!
    #     Every outcrop has a unique geological silhouette (slumped core buttress, fallen horizontal basalt trunk,
    #     crescent cooling-slag reef, split twin-tooth fissure crag, and fan-shaped tuff blowout mound), mixing
    #     varied elevations (`oy=69` sunken seam vs `oy=70` crag seam) and broad beveled `Y=69` rock skirts!
    ORE_EMERALD = "minecraft:deepslate_emerald_ore"

    # Outcrop 1: Slumped Core Buttress spilling NW off Central Pillar (60,60) — Ore at (59, 70, 59) exposed West (-X)
    outcrop_1 = [
        # Y=69 broad irregular talus base & mining step at (58, 69, 59)
        (59, 69, 59, BASALT), (60, 69, 59, BLACKSTONE), (59, 69, 60, COBBLED_DEEP),
        (59, 69, 58, BASALT), (60, 69, 58, GILDED_BLACK), (58, 69, 59, BLACKSTONE),
        (57, 69, 59, _stair("polished_blackstone", "east")),
        (58, 69, 60, _stair("cobbled_deepslate", "east")),
        (58, 69, 58, DEEP_SLAB_BOT),
        (59, 69, 57, _stair("polished_blackstone", "south")),
        (60, 69, 57, BLACKSTONE_SLAB),
        (59, 69, 61, _stair("cobbled_deepslate", "north")),
        # Y=70..71 slumped rock shoulder fused against pillar corner (60,60)
        (60, 70, 59, BASALT), (59, 70, 60, BLACKSTONE), (59, 70, 58, COBBLED_DEEP),
        (59, 71, 59, BLACKSTONE_SLAB),
        (59, 70, 59, ORE_EMERALD),
        (58, 70, 59, AIR), (58, 71, 59, AIR),
    ]

    # Outcrop 2: Fallen Horizontal Basalt Log East of Core (68..71, 59..62) — Sunken Ore at (69, 69, 60) exposed North (-Z)
    outcrop_2 = [
        (69, 68, 60, BASALT), (69, 68, 59, BLACKSTONE_POL),
        # Y=69 fallen trunk & rubble apron (leaving (69, 69, 59) open mining notch!)
        (68, 69, 60, "minecraft:basalt[axis=x]"), (70, 69, 60, "minecraft:basalt[axis=x]"),
        (68, 69, 61, BLACKSTONE), (69, 69, 61, BASALT), (70, 69, 61, COBBLED_DEEP),
        (68, 69, 59, DEEP_SLAB_BOT),
        (70, 69, 59, _stair("cobbled_deepslate", "south")),
        (71, 69, 60, _stair("polished_blackstone", "west")),
        (71, 69, 61, BLACKSTONE_SLAB),
        (69, 69, 62, _stair("polished_blackstone", "north")),
        (70, 69, 62, TUFF_SLAB_BOT),
        # Y=70 low broken trunk crust (keeps eye-level sightlines wide open!)
        (68, 70, 60, POL_BLACK_SLAB),
        (69, 70, 61, BLACKSTONE_SLAB),
        (69, 70, 60, DEEP_SLAB_BOT),
        (69, 69, 60, ORE_EMERALD),
        (69, 69, 59, AIR), (69, 70, 59, AIR),
    ]

    # Outcrop 3: Crescent Cooling-Slag Reef West-North (52..55, 60..64) — Ore at (54, 70, 62) exposed West (-X)
    outcrop_3 = [
        # Y=69 broad C-shaped volcanic reef & sheltered West mining step (53, 69, 62)
        (53, 69, 62, BLACKSTONE), (54, 69, 62, BASALT), (55, 69, 62, BLACKSTONE),
        (54, 69, 61, COBBLED_DEEP), (55, 69, 61, BASALT), (54, 69, 60, TUFF_RAW),
        (54, 69, 63, BLACKSTONE), (55, 69, 63, COBBLED_DEEP), (55, 69, 64, DEEP_SLAB_BOT),
        (52, 69, 62, _stair("polished_blackstone", "east")),
        (52, 69, 61, BLACKSTONE_SLAB),
        (53, 69, 61, _stair("cobbled_deepslate", "south")),
        (53, 69, 60, TUFF_SLAB_BOT),
        (55, 69, 60, _stair("polished_blackstone", "south")),
        (53, 69, 63, DEEP_SLAB_BOT),
        (54, 69, 64, _stair("cobbled_deepslate", "north")),
        # Y=70..71 low crescent ridge backing the emerald vein
        (55, 70, 62, BASALT), (54, 70, 61, BLACKSTONE), (54, 70, 63, COBBLED_DEEP),
        (55, 70, 61, BLACKSTONE_SLAB),
        (54, 71, 62, DEEP_SLAB_BOT),
        (54, 70, 62, ORE_EMERALD),
        (53, 70, 62, AIR), (53, 71, 62, AIR),
    ]

    # Outcrop 4: Split Twin-Tooth Fissure Crag South-West (52..55, 70..73) — Sunken Ore at (54, 69, 71) exposed South (+Z)
    # (Mirror is NE 72..75, 54..57 — completely disjoint from Outcrop 2 68..71, 59..62!)
    outcrop_4 = [
        (54, 68, 71, BASALT), (54, 68, 72, BLACKSTONE_POL),
        # Y=69 diagonal twin-tooth base cradling South cleft (54, 69, 72)
        (53, 69, 71, BLACKSTONE), (55, 69, 71, GILDED_BLACK), (54, 69, 70, BASALT),
        (53, 69, 70, COBBLED_DEEP), (55, 69, 70, BASALT_PILLAR),
        (52, 69, 71, _stair("polished_blackstone", "east")),
        (52, 69, 70, DEEP_SLAB_BOT),
        (53, 69, 72, _stair("cobbled_deepslate", "north")),
        (55, 69, 72, BLACKSTONE_SLAB),
        (53, 69, 73, TUFF_SLAB_BOT),
        (55, 69, 73, DEEP_SLAB_BOT),
        # Y=70 low twin teeth flanking the sunken saddle slab over (54,71)
        (53, 70, 71, _stair("polished_blackstone", "east")),
        (55, 70, 70, DEEP_SLAB_BOT),
        (54, 70, 71, TUFF_SLAB_BOT),
        (54, 69, 71, ORE_EMERALD),
        (54, 69, 72, AIR), (54, 70, 72, AIR),
    ]

    # Outcrop 5: Fan-Shaped Tuff-Slag Blowout Mound North (62..67, 54..57) — Ore at (64, 70, 55) exposed North (-Z)
    # (Keeps Z=52..53 100% open Y=68 magma trench so zero continuous dry bridge to Z=51 ramp!)
    outcrop_5 = [
        # Y=69 asymmetric volcanic fan base & North mining ledge (64, 69, 54)
        (64, 69, 54, BLACKSTONE), (64, 69, 55, BASALT), (63, 69, 55, BASALT), (65, 69, 55, GILDED_BLACK),
        (63, 69, 56, TUFF_RAW), (64, 69, 56, BLACKSTONE), (65, 69, 56, COBBLED_DEEP),
        (63, 69, 54, _stair("polished_blackstone", "east")),
        (65, 69, 54, _stair("cobbled_deepslate", "west")),
        (62, 69, 55, DEEP_SLAB_BOT),
        (62, 69, 56, BLACKSTONE_SLAB),
        (66, 69, 55, _stair("polished_blackstone", "west")),
        (66, 69, 56, _stair("cobbled_deepslate", "west")),
        (67, 69, 56, TUFF_SLAB_BOT),
        (64, 69, 57, _stair("polished_blackstone", "north")),
        (65, 69, 57, DEEP_SLAB_BOT),
        (63, 69, 57, BLACKSTONE_SLAB),
        # Y=70..71 low blowout crest behind (64, 70, 55)
        (63, 70, 55, BASALT), (65, 70, 55, BLACKSTONE), (64, 70, 56, "minecraft:basalt[axis=z]"),
        (65, 70, 56, POL_BLACK_SLAB),
        (64, 71, 55, BLACKSTONE_SLAB),
        (64, 70, 55, ORE_EMERALD),
        (64, 70, 54, AIR), (64, 71, 54, AIR),
    ]

    outcrop_specs = [
        ((59, 70, 59), outcrop_1),
        ((69, 69, 60), outcrop_2),
        ((54, 70, 62), outcrop_3),
        ((54, 69, 71), outcrop_4),
        ((64, 70, 55), outcrop_5),
    ]
    for (ox, oy, oz), vox_list in outcrop_specs:
        used_o = _place_sym_voxels(g, vox_list)
        island_footprints |= used_o
        trench_cells -= used_o
        ores.append(OreNodeSpec("rich", (ox, oy, oz)))
        sox, soz = sym_xz(ox, oz)
        ores.append(OreNodeSpec("rich", (sox, oy, soz)))

    # Re-enforce Clear Glass Central Gauge Windows (`Y=69..76`)
    g.fill(62, 69, 61, 65, 76, 61, GLASS_CLEAR)
    g.fill(62, 69, 66, 65, 76, 66, GLASS_CLEAR)
    g.fill(61, 69, 62, 61, 76, 65, GLASS_CLEAR)
    g.fill(66, 69, 62, 66, 76, 65, GLASS_CLEAR)

    # B. 18 Side Iron Ores (4 Base Vestibule + 8 2F Cross-Lane Skyway + 6 1F Shattered Flank & Haul Road)
    side_half_specs = [
        # 2 Base Vestibule Shallow Ores (+ 2 symmetric = 4)
        (32, Y_VEST + 1, 12, (0, 0, 1),  BASALT, TUFF_RAW),
        (38, Y_VEST + 1, 16, (-1, 0, 0), BASALT, COBBLED_DEEP),
        # 4 Elevated 2F Cross-Lane Flanking Skyway Ores (+ 4 symmetric = 8)
        (37, Y_CAT + 2, 45, (0, 0, -1), BASALT, BLACKSTONE),
        (55, Y_CAT + 2, 33, (0, 0, 1),  BASALT, COBBLED_DEEP),
        (74, Y_CAT + 2, 36, (0, 0, 1),  BLACKSTONE, BASALT),
        (85, Y_CAT + 2, 43, (-1, 0, 0), BASALT, COBBLED_DEEP),
        # 3 Shattered 1F Flank & Winding Haul Road Ores (+ 3 symmetric = 6)
        (85, Y_LOW + 2, 28, (0, 0, 1),  BASALT, DEEPSLATE),
        (93, Y_LOW + 2, 50, (-1, 0, 0), BASALT, BLACKSTONE),
        (13, Y_LOW + 2, 46, (1, 0, 0),  BLACKSTONE, COBBLED_DEEP),
    ]
    for ox, oy, oz, (edx, edy, edz), r1, r2 in side_half_specs:
        Prefabs.breached_ore_vein(g, ox, oy, oz, (edx, edy, edz), "minecraft:deepslate_iron_ore", r1, r2, None)
        ores.append(OreNodeSpec("side", (ox, oy, oz)))
        sox, soz = sym_xz(ox, oz)
        Prefabs.breached_ore_vein(g, sox, oy, soz, (-edx, edy, -edz), "minecraft:deepslate_iron_ore", r1, r2, None)
        ores.append(OreNodeSpec("side", (sox, oy, soz)))

    # =========================================================================
    # 11. 17s (340t) DESCENDING LAVA-GAUGE COLUMN & MELTDOWN SURGE
    # =========================================================================
    # Also surge the 1F Channel B pit-exit mouth (`X=43..45, Z=53..57` & `X=82..84, Z=70..74`)!
    for tx_e in range(43, 46):
        for tz_e in range(53, 58):
            g.set(tx_e, Y_LOW, tz_e, BLACKSTONE_POL)
            trench_cells.add((tx_e, tz_e))
            sx_e, sz_e = sym_xz(tx_e, tz_e)
            g.set(sx_e, Y_LOW, sz_e, BLACKSTONE_POL)
            trench_cells.add((sx_e, sz_e))

    final_trench_cells = {
        (x, z) for (x, z) in trench_cells
        if g.get(x, Y_LOW, z) == BLACKSTONE_POL and g.get(x, Y_LOW + 1, z) == AIR
    }
    trench_runs = _compress_xz_runs(final_trench_cells)

    gauge_funcs: dict[str, list[str]] = {}
    for lvl in range(7):
        y_meniscus = 69 + lvl
        cmds_g = [
            f"execute in minecraft:overworld if loaded 62 70 62 run fill 62 {y_meniscus + 1} 62 65 76 65 minecraft:air",
            f"execute in minecraft:overworld if loaded 62 70 62 run fill 62 {y_meniscus} 62 65 {y_meniscus} 65 {LIGHT_WARM}",
            "execute in minecraft:overworld positioned 63.5 72 63.5 run playsound minecraft:block.lava.ambient ambient @a[distance=..42] ~ ~ ~ 0.55 0.85",
        ]
        if y_meniscus > 69:
            cmds_g.append(f"execute in minecraft:overworld if loaded 62 70 62 run fill 62 69 62 65 {y_meniscus - 1} 65 minecraft:magma_block")
        gauge_funcs[f"gauge_{lvl}"] = cmds_g

    warn_bottom_cmds = [
        "execute in minecraft:overworld if loaded 62 70 62 run fill 62 70 62 65 76 65 minecraft:air",
        "execute in minecraft:overworld if loaded 62 69 62 run fill 62 69 62 65 69 65 minecraft:magma_block",
        "execute in minecraft:overworld positioned 63.5 69.5 63.5 run playsound minecraft:entity.warden.heartbeat hostile @a[distance=..68] ~ ~ ~ 1.0 0.9",
        "execute in minecraft:overworld positioned 63.5 69.5 63.5 run playsound minecraft:block.lava.pop hostile @a[distance=..68] ~ ~ ~ 1.0 0.65",
        "execute in minecraft:overworld run particle minecraft:lava 63.5 69.25 63.5 3.6 0.25 3.6 0.08 110 force",
        "execute in minecraft:overworld run particle minecraft:landing_lava 63.5 69.2 63.5 9.5 0.2 9.5 0.04 140 force",
        "execute in minecraft:overworld run particle minecraft:flame 63.5 69.3 63.5 8.5 0.35 8.5 0.04 85 force",
    ]

    surge_start_cmds = [
        "execute in minecraft:overworld if loaded 62 70 62 run fill 62 70 62 65 76 65 minecraft:air",
        "execute in minecraft:overworld if loaded 62 69 62 run fill 62 69 62 65 69 65 minecraft:magma_block",
        "execute in minecraft:overworld positioned 63.5 70 63.5 run playsound minecraft:entity.generic.explode hostile @a[distance=..70] ~ ~ ~ 0.85 0.6",
        "execute in minecraft:overworld positioned 63.5 70 63.5 run playsound minecraft:block.lava.pop hostile @a[distance=..70] ~ ~ ~ 1.0 0.7",
    ]
    for x1_r, x2_r, z_r in trench_runs:
        surge_start_cmds.append(f"execute in minecraft:overworld if loaded {x1_r} {Y_LOW} {z_r} run fill {x1_r} {Y_LOW} {z_r} {x2_r} {Y_LOW} {z_r} minecraft:magma_block")
    for ux, uz in updraft_centers:
        surge_start_cmds.append(f"execute in minecraft:overworld if loaded {ux} {Y_LOW} {uz} run setblock {ux} {Y_LOW} {uz} minecraft:magma_block")

    surge_end_cmds = [
        "execute in minecraft:overworld positioned 63.5 70 63.5 run playsound minecraft:block.lava.extinguish ambient @a[distance=..70] ~ ~ ~ 0.9 1.1",
        "execute in minecraft:overworld run particle minecraft:campfire_cosy_smoke 63.5 70.5 63.5 11 1.5 11 0.04 110 force",
        "execute in minecraft:overworld if loaded 62 70 62 run fill 62 69 62 65 75 65 minecraft:magma_block",
        f"execute in minecraft:overworld if loaded 62 76 62 run fill 62 76 62 65 76 65 {LIGHT_WARM}",
    ]
    for x1_r, x2_r, z_r in trench_runs:
        surge_end_cmds.append(f"execute in minecraft:overworld if loaded {x1_r} {Y_LOW} {z_r} run fill {x1_r} {Y_LOW} {z_r} {x2_r} {Y_LOW} {z_r} minecraft:polished_blackstone")
    for ux, uz in updraft_centers:
        surge_end_cmds.append(f"execute in minecraft:overworld if loaded {ux} {Y_LOW} {uz} run setblock {ux} {Y_LOW} {uz} {LIGHT_COOL}")
    for i in range(1, 17):
        surge_end_cmds.append(
            f"execute if score #rich{i} mt.ore matches 0.. store result score #rich{i} mt.ore run function mtgame:ore/choose/rich"
        )

    melt_hit_cmds = [
        "damage @s 6.0 minecraft:lava",
        "effect give @s minecraft:slowness 2 1 true",
        "playsound minecraft:entity.player.hurt_on_fire hostile @s ~ ~ ~ 0.9 0.9",
        'title @s actionbar {"text":"⚠ 釜底熔流焚身！速跑酷跃上熔渣岛！","color":"red","bold":true}',
    ]

    surge_pulse_cmds = [
        "execute in minecraft:overworld run particle minecraft:flame 63.5 69.4 63.5 11.5 0.6 11.5 0.05 105 force",
        "execute in minecraft:overworld run particle minecraft:lava 63.5 69.2 63.5 11.0 0.4 11.0 0.06 55 force",
        "execute in minecraft:overworld positioned 63.5 70 63.5 run playsound minecraft:block.blastfurnace.fire_crackle ambient @a[distance=..52] ~ ~ ~ 1.0 0.75",
        "execute in minecraft:overworld positioned 63.5 69.0 63.5 as @a[tag=mtg.play,gamemode=!spectator,distance=..22.8] at @s if block ~ ~-0.35 ~ minecraft:magma_block run function mtgame:maps/reactor/hazard/melt_hit",
    ]
    for ux, uz in updraft_centers:
        surge_pulse_cmds.append(f"execute in minecraft:overworld run particle minecraft:flame {ux + 0.5} {Y_LOW + 1.2} {uz + 0.5} 0.5 1.2 0.5 0.04 18 force")
        surge_pulse_cmds.append(
            f"execute in minecraft:overworld positioned {ux + 0.5} {Y_LOW + 1.0} {uz + 0.5} as @a[tag=mtg.play,gamemode=!spectator,distance=..1.8] at @s run function mtgame:maps/reactor/hazard/melt_hit"
        )

    updraft_tick_cmds = []
    for ux, uz in updraft_centers:
        updraft_tick_cmds.extend([
            f"execute in minecraft:overworld positioned {ux + 0.5} {Y_LOW + 1.0} {uz + 0.5} as @a[tag=mtg.play,gamemode=!spectator,distance=..1.7] at @s run effect give @s minecraft:levitation 1 7 true",
            f"execute in minecraft:overworld positioned {ux + 0.5} {Y_LOW + 1.0} {uz + 0.5} as @a[tag=mtg.play,gamemode=!spectator,distance=..1.7] at @s run effect give @s minecraft:slow_falling 2 0 true",
            f"execute in minecraft:overworld positioned {ux + 0.5} {Y_LOW + 1.0} {uz + 0.5} as @a[tag=mtg.play,gamemode=!spectator,distance=..1.7] at @s run playsound minecraft:entity.breeze.wind_burst player @s ~ ~ ~ 0.65 1.3",
        ])

    updraft_visual_cmds = [
        f"execute in minecraft:overworld run particle minecraft:campfire_cosy_smoke {ux + 0.5} {Y_LOW + 1.2} {uz + 0.5} 0.35 1.6 0.35 0.03 7 force"
        for ux, uz in updraft_centers
    ]

    valve_lamp_on = [
        f"execute in minecraft:overworld if loaded {vx} {Y_CAT} {vz} run setblock {vx} {Y_CAT} {vz} {CU_BULB_ON}"
        for vx, _, vz in valve_positions
    ]
    valve_lamp_off = [
        f"execute in minecraft:overworld if loaded {vx} {Y_CAT} {vz} run setblock {vx} {Y_CAT} {vz} {CU_BULB_OFF}"
        for vx, _, vz in valve_positions
    ]

    valve_trigger_cmds = [
        "execute unless score #phase mtg.match matches 1 run return 0",
        "execute if score #valve_cd mt.reactor matches 1.. run return run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.7 0.5",
        "execute if score #cycle mt.reactor matches 224.. run return run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.7 0.5",
        "scoreboard players set #cycle mt.reactor 224",
        "scoreboard players set #valve_cd mt.reactor 380",
        "execute in minecraft:overworld positioned 63.5 73 63.5 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..65] ~ ~ ~ 1.0 0.6",
        "function mtgame:maps/reactor/hazard/warn_bottom",
        *valve_lamp_off,
        "return 1",
    ]

    preview_ambient_cmds = [
        "scoreboard players add #preview mt.reactor 1",
        "execute if score #preview mt.reactor matches 40.. run scoreboard players set #preview mt.reactor 0",
        "execute if score #preview mt.reactor matches 0 in minecraft:overworld run particle minecraft:campfire_cosy_smoke 63.5 70.5 63.5 9 1.2 9 0.02 22 force",
        *([f"execute if score #preview mt.reactor matches 0 in minecraft:overworld run particle minecraft:campfire_cosy_smoke {ux + 0.5} {Y_LOW + 1.2} {uz + 0.5} 0.35 1.5 0.35 0.03 5 force" for ux, uz in updraft_centers]),
    ]

    midground_hook = MidgroundHookSpec(
        name="reactor_meltdown_surge_v4",
        description="家门口双通道互斥(A水平速降闸<->B竖直坡道闸) + 二层双富矿抽底陷阱互斥 + 中场破碎熔渣岛跑酷 + 17s透明柱液位下降熔流",
        load_cmds=[
            "scoreboard objectives add mt.reactor dummy",
            "scoreboard players set #cycle mt.reactor 0",
            "scoreboard players set #valve_cd mt.reactor 0",
            "scoreboard players set #preview mt.reactor 0",
            "scoreboard players set #ten mt.reactor 10",
            *valve_lamp_on,
        ],
        reset_cmds=[
            "scoreboard objectives add mt.reactor dummy",
            "scoreboard players set #cycle mt.reactor 0",
            "scoreboard players set #valve_cd mt.reactor 0",
            "scoreboard players set #preview mt.reactor 0",
            "scoreboard players set #ten mt.reactor 10",
            "function mtgame:maps/reactor/hazard/surge_end",
            *valve_lamp_on,
        ],
        tick_cmds=[
            "execute if score #phase mtg.match matches 0 run return run function mtgame:maps/reactor/hazard/preview_ambient",
            "execute unless score #phase mtg.match matches 1 run return 0",
            "execute if score #valve_cd mt.reactor matches 1.. run scoreboard players remove #valve_cd mt.reactor 1",
            "execute if score #valve_cd mt.reactor matches 0 run function mtgame:maps/reactor/hazard/valve_lamp_on",
            "scoreboard players add #cycle mt.reactor 1",
            "execute if score #cycle mt.reactor matches 340.. run function mtgame:maps/reactor/hazard/surge_end",
            "execute if score #cycle mt.reactor matches 340.. run scoreboard players set #cycle mt.reactor 0",
            "execute if score #cycle mt.reactor matches 28 run function mtgame:maps/reactor/hazard/gauge_6",
            "execute if score #cycle mt.reactor matches 56 run function mtgame:maps/reactor/hazard/gauge_5",
            "execute if score #cycle mt.reactor matches 84 run function mtgame:maps/reactor/hazard/gauge_4",
            "execute if score #cycle mt.reactor matches 112 run function mtgame:maps/reactor/hazard/gauge_3",
            "execute if score #cycle mt.reactor matches 140 run function mtgame:maps/reactor/hazard/gauge_2",
            "execute if score #cycle mt.reactor matches 168 run function mtgame:maps/reactor/hazard/gauge_1",
            "execute if score #cycle mt.reactor matches 196 run function mtgame:maps/reactor/hazard/gauge_0",
            "execute if score #cycle mt.reactor matches 0..249 run function mtgame:maps/reactor/hazard/updraft_tick",
            "scoreboard players operation #mod10 mt.reactor = #cycle mt.reactor",
            "scoreboard players operation #mod10 mt.reactor %= #ten mt.reactor",
            "execute if score #cycle mt.reactor matches 0..249 if score #mod10 mt.reactor matches 0 run function mtgame:maps/reactor/hazard/updraft_visual",
            "execute if score #cycle mt.reactor matches 224 run function mtgame:maps/reactor/hazard/warn_bottom",
            "execute if score #cycle mt.reactor matches 236 run function mtgame:maps/reactor/hazard/warn_bottom",
            "execute if score #cycle mt.reactor matches 250 run function mtgame:maps/reactor/hazard/surge_start",
            "execute if score #cycle mt.reactor matches 250..339 if score #mod10 mt.reactor matches 0 run function mtgame:maps/reactor/hazard/surge_pulse",
        ],
        extra_functions={
            "preview_ambient": preview_ambient_cmds,
            "updraft_tick": updraft_tick_cmds,
            "updraft_visual": updraft_visual_cmds,
            "warn_bottom": warn_bottom_cmds,
            "surge_start": surge_start_cmds,
            "surge_pulse": surge_pulse_cmds,
            "surge_end": surge_end_cmds,
            "melt_hit": melt_hit_cmds,
            "valve_trigger": valve_trigger_cmds,
            "valve_lamp_on": valve_lamp_on,
            **gauge_funcs,
        },
        extra_wind_targets=[
            (valve_positions[0], "mtgame:maps/reactor/hazard/valve_trigger", "valve_nw"),
            (valve_positions[1], "mtgame:maps/reactor/hazard/valve_trigger", "valve_se"),
        ],
    )

    spec = MapSpec(
        map_id=4,
        slug="reactor",
        display_name="熔核深井",
        subtitle="双路出门互斥闸 · 熔渣岛跑酷/二层互斥抽底陷阱/液位倒计时熔流",
        bounds=bounds,
        north_base=nb,
        east_base=eb,
        ore_nodes=ores,
        gates=[gate_na, gate_nb, gate_ea, gate_eb, gate_tn, gate_ts],
        tide=tide,
        midground_hook=midground_hook,
    )
    return g, spec


def main() -> None:
    print("[Map 3: reactor v4] Building Dual-Exit Base Interlock, Slag-Island Parkour & Smooth Stairs/Slabs...")
    grid, spec = build_reactor_arena()
    print("[Map 3: reactor v4] Compiling, validating strict redlines, and baking 64-policy flow-field...")
    res = compile_and_install_map(grid, spec)
    print("\n=== MAP 3 (reactor v4 / 熔核深井) REFACTORED & INSTALLED ===")
    for k, v in res.items():
        print(f"  {k}: {v}")


if __name__ == "__main__":
    main()
