"""
Refactored Map 5 Builder — `collider` (「量子对撞环」 / Compact Underground Ring Beam Tunnel & Amethyst Core)

Overhauled Spatial & Tactical Architecture (Eliminating Giant Empty Domes & Flat-Floor Bare Ores):
  - Compact Annular Beamline Tunnel (Width 5 Blocks, Net Height 5 Blocks!):
      * Ring `R = 23.0 .. 28.0` (`floor Y=68, ceiling Y=74 -> net height 5`) with 16 curved
        blackstone/copper-bulb arch ribs (`弧形拱肋`), glowing purple optical floor track,
        staggered dipole-magnet cover baffles, and 8 lateral cover alcoves (`侧向掩体凹槽`).
  - 4-Quadrant Intersecting Vein Cavities & Diagonal Tangent Secret Passages:
      * Solid bedrock between Ring (`R=23`) and Core (`R=14.5`) pierced by oblique tangent
        secret drifts (`width 4, net height 5`) and 4 multi-elevation Quadrant Vein Cavities
        (`net height 7`, stepped `Y=68 -> Y=71 -> Y=74` parkour jump-slash ledges).
      * Zero straight cross-map sniper lines!
  - Central Amethyst-Obsidian Ore-Vein Core (Net Height 10..11 Blocks, Strictly <= 12!):
      * Sculpted central Amethyst-Basalt-Crying-Obsidian Crystal Cluster Spire (`R<=5.2`)
        with stepped crystal slopes (`Y=69..71`) + 4 Basalt-Amethyst Vein Pillars.
      * All 16 Rich Ores & 16 Side Ores are naturally embedded 4..5 faces deep into crystal
        slopes, basalt vein pillars, and lateral ring alcoves (ZERO flat-ground bare 1x1 ores!).
  - 4 Interlocked Phase-Sector Gates (Q1<->Q2, Q4<->Q3) + Sight Windows & Wind-Charge Sniper Ports.
  - Exact 180-Degree Point Symmetry `(x, z) <-> (127 - x, 127 - z)` around `(64.0, 64.0)`.
"""
from __future__ import annotations

import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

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
WALL_MAIN = "minecraft:polished_blackstone_bricks"
WALL_DARK = "minecraft:blackstone"
WALL_CHISEL = "minecraft:chiseled_polished_blackstone"
WALL_GILDED = "minecraft:gilded_blackstone"
WALL_CRYING = "minecraft:crying_obsidian"
BASALT = "minecraft:smooth_basalt"
DEEPSLATE = "minecraft:deepslate"
FLOOR_MAIN = "minecraft:polished_blackstone"
AMETHYST = "minecraft:amethyst_block"
GLASS_PURPLE = "minecraft:purple_stained_glass"
GLASS_TINTED = "minecraft:tinted_glass"
GRATE = "minecraft:waxed_copper_grate"
BULB_ON = "minecraft:waxed_copper_bulb[lit=true,powered=false]"
BULB_OFF = "minecraft:waxed_copper_bulb[lit=false,powered=false]"
SEA_LIGHT = "minecraft:sea_lantern"
BS_SLAB_BOT = "minecraft:polished_blackstone_brick_slab[type=bottom,waterlogged=false]"
BS_WALL = "minecraft:polished_blackstone_brick_wall"
BARS = "minecraft:iron_bars"

CX = 64.0
CZ = 64.0
Y_MAIN = 68  # Ring beamline, tangent tunnels, quadrant cavities & central core floor (feet 69)
Y_UP = 74    # Upper tangent overpass galleries & Wind-Charge gate sniper balconies (feet 75)
Y_BASE = 75  # North Cyan & South Orange tangent injection bases (feet 76)


def sym_xz(x: int, z: int) -> tuple[int, int]:
    return 127 - x, 127 - z


def _carve_col_drift(
    g: VoxelGrid,
    x1: int,
    z1: int,
    x2: int,
    z2: int,
    y_floor: int,
    height: int = 5,
    floor_blk: str = FLOOR_MAIN,
    track_axis: str = "",
) -> None:
    if x1 > x2:
        x1, x2 = x2, x1
    if z1 > z2:
        z1, z2 = z2, z1
    g.fill(x1, y_floor, z1, x2, y_floor, z2, floor_blk)
    g.fill(x1, y_floor + 1, z1, x2, y_floor + height, z2, AIR)
    g.fill(x1, y_floor + height + 1, z1, x2, y_floor + height + 1, z2, WALL_CHISEL)

    if track_axis == "x" and z2 - z1 >= 2:
        zm = (z1 + z2) // 2
        for x in range(x1, x2 + 1):
            g.set(x, y_floor, zm, GLASS_PURPLE)
            g.set(x, y_floor - 1, zm, SEA_LIGHT if (x % 3 == 0) else AMETHYST)
            if (x - x1) % 4 == 1:
                g.set(x, y_floor + height + 1, zm, BULB_ON)
                if x1 < x < x2:
                    g.fill(x, y_floor + height, z1, x, y_floor + height, z2, WALL_MAIN)
                    g.set(x, y_floor + height, zm, SEA_LIGHT)
    elif track_axis == "z" and x2 - x1 >= 2:
        xm = (x1 + x2) // 2
        for z in range(z1, z2 + 1):
            g.set(xm, y_floor, z, GLASS_PURPLE)
            g.set(xm, y_floor - 1, z, SEA_LIGHT if (z % 3 == 0) else AMETHYST)
            if (z - z1) % 4 == 1:
                g.set(xm, y_floor + height + 1, z, BULB_ON)
                if z1 < z < z2:
                    g.fill(x1, y_floor + height, z, x2, y_floor + height, z, WALL_MAIN)
                    g.set(xm, y_floor + height, z, SEA_LIGHT)
    else:
        xm, zm = (x1 + x2) // 2, (z1 + z2) // 2
        g.set(xm, y_floor, zm, AMETHYST)
        g.set(xm, y_floor + height + 1, zm, SEA_LIGHT)


def _carve_sym_col_drift(
    g: VoxelGrid,
    x1: int,
    z1: int,
    x2: int,
    z2: int,
    y_floor: int,
    height: int = 5,
    floor_blk: str = FLOOR_MAIN,
    track_axis: str = "",
) -> None:
    _carve_col_drift(g, x1, z1, x2, z2, y_floor, height, floor_blk, track_axis)
    sx1, sz1 = sym_xz(x1, z1)
    sx2, sz2 = sym_xz(x2, z2)
    _carve_col_drift(g, sx1, sz1, sx2, sz2, y_floor, height, floor_blk, track_axis)


def _carve_col_stair_z(
    g: VoxelGrid,
    x1: int,
    x2: int,
    z_start: int,
    z_dir: int,
    y_start: int,
    steps: int,
    headroom: int = 5,
) -> None:
    xm = (x1 + x2) // 2
    for i in range(steps + 1):
        z = z_start + i * z_dir
        yf = y_start + i
        g.fill(x1, yf, z, x2, yf, z, FLOOR_MAIN)
        g.fill(x1, yf + 1, z, x2, yf + headroom, z, AIR)
        g.fill(x1, yf + headroom + 1, z, x2, yf + headroom + 1, z, WALL_CHISEL)
        g.set(xm, yf, z, AMETHYST if (i % 2 == 0) else FLOOR_MAIN)
        if i % 2 == 0:
            g.set(xm, yf + headroom + 1, z, SEA_LIGHT)
        if i > 0:
            g.fill(x1, yf + 1, z - z_dir, x2, yf + headroom, z - z_dir, AIR)


def _carve_col_stair_x(
    g: VoxelGrid,
    z1: int,
    z2: int,
    x_start: int,
    x_dir: int,
    y_start: int,
    steps: int,
    headroom: int = 5,
) -> None:
    zm = (z1 + z2) // 2
    for i in range(steps + 1):
        x = x_start + i * x_dir
        yf = y_start + i
        g.fill(x, yf, z1, x, yf, z2, FLOOR_MAIN)
        g.fill(x, yf + 1, z1, x, yf + headroom, z2, AIR)
        g.fill(x, yf + headroom + 1, z1, x, yf + headroom + 1, z2, WALL_CHISEL)
        g.set(x, yf, zm, AMETHYST if (i % 2 == 0) else FLOOR_MAIN)
        if i % 2 == 0:
            g.set(x, yf + headroom + 1, zm, SEA_LIGHT)
        if i > 0:
            g.fill(x - x_dir, yf + 1, z1, x - x_dir, yf + headroom, z2, AIR)


def build_collider_map() -> tuple[VoxelGrid, MapSpec]:
    bounds = ArenaBounds(6, 62, 2, 121, 85, 125)
    g = VoxelGrid(bounds, default_block=AIR)

    # =========================================================================
    # 1. SOLID BLACKSTONE & BASALT BEDROCK MASS (100% SEALED WITH OUTER AIR MARGIN)
    # =========================================================================
    g.fill(8, 64, 4, 119, 83, 123, WALL_MAIN)
    g.fill(10, 65, 6, 117, 82, 121, BASALT)

    # =========================================================================
    # 2. COMPACT ANNULAR BEAMLINE TUNNEL (R = 23.0..28.0 -> 5 WIDE, 5 TALL!)
    #    + CURVED ARCH RIBS + 8 LATERAL COVER ALCOVES
    # =========================================================================
    # Carve 5-wide x 5-tall annular synchrotron beamline (floor Y=68, air Y=69..73, ceiling Y=74)
    g.fill_cylinder(CX, CZ, Y_MAIN, Y_MAIN, 28.2, FLOOR_MAIN, inner_radius=22.8)
    g.fill_cylinder(CX, CZ, Y_MAIN + 1, Y_MAIN + 5, 28.0, AIR, inner_radius=23.0)
    g.fill_cylinder(CX, CZ, Y_MAIN + 6, Y_MAIN + 6, 28.5, WALL_CHISEL, inner_radius=22.5)
    # Glowing double-layer purple optical beamline down center of ring (R = 25.0..26.2)
    g.fill_cylinder(CX, CZ, Y_MAIN, Y_MAIN, 26.2, GLASS_PURPLE, inner_radius=24.8)
    g.fill_cylinder(CX, CZ, Y_MAIN - 1, Y_MAIN - 1, 26.2, AMETHYST, inner_radius=24.8)

    # 16 Curved Arch Ribs (`弧形拱肋`) + glowing copper-bulb/sea-lantern magnet coils every 22.5 deg!
    for idx in range(16):
        deg = idx * 22.5
        rad = math.radians(deg)
        for r_step in (23.2, 24.4, 25.5, 26.6, 27.8):
            rx = int(round(CX + math.cos(rad) * r_step - 0.5))
            rz = int(round(CZ + math.sin(rad) * r_step - 0.5))
            if r_step in (23.2, 27.8):
                # Side wall arch haunches
                g.set(rx, Y_MAIN + 4, rz, WALL_CHISEL)
                g.set(rx, Y_MAIN + 5, rz, WALL_CHISEL)
            else:
                # Overhead arch crown + magnet lamp
                g.set(rx, Y_MAIN + 5, rz, BULB_ON if abs(r_step - 25.5) < 0.3 else WALL_GILDED)
                g.set(rx, Y_MAIN - 1, rz, SEA_LIGHT)

    # 8 Lateral Cover Alcoves (`侧向掩体凹槽`) carved into the outer wall of the Beam Ring (R = 28..31.5)
    for deg in (22.5, 67.5, 112.5, 157.5):
        rad = math.radians(deg)
        ax = int(round(CX + math.cos(rad) * 29.8 - 0.5))
        az = int(round(CZ + math.sin(rad) * 29.8 - 0.5))
        for px, pz in ((ax, az), sym_xz(ax, az)):
            g.fill(px - 2, Y_MAIN, pz - 2, px + 2, Y_MAIN, pz + 2, FLOOR_MAIN)
            g.fill(px - 2, Y_MAIN + 1, pz - 2, px + 2, Y_MAIN + 4, pz + 2, AIR)
            g.fill(px - 2, Y_MAIN + 5, pz - 2, px + 2, Y_MAIN + 5, pz + 2, WALL_CHISEL)
            g.set(px, Y_MAIN + 5, pz, SEA_LIGHT)
            # Protective 2-tall dipole cover pillar at mouth edge of alcove
            bx = px - 1 if px > 64 else px + 1
            g.set(bx, Y_MAIN + 1, pz, WALL_GILDED)
            g.set(bx, Y_MAIN + 2, pz, BS_SLAB_BOT)

    # =========================================================================
    # 3. CENTRAL AMETHYST-OBSIDIAN ORE-VEIN CORE (R <= 14.2, NET HEIGHT <= 11!)
    # =========================================================================
    # Outer core ring (R = 9.5..14.2): ceiling Y=78 -> net height 9!
    g.fill_cylinder(CX, CZ, Y_MAIN, Y_MAIN, 14.5, FLOOR_MAIN)
    g.fill_cylinder(CX, CZ, Y_MAIN + 1, 77, 14.2, AIR)
    g.fill_cylinder(CX, CZ, 78, 78, 14.8, WALL_CHISEL)
    # Inner dome crown (R <= 9.5): air up to Y=78, ceiling Y=79 -> max net height 10..11 <= 12!
    g.fill_cylinder(CX, CZ, 78, 78, 9.5, AIR)
    g.fill_cylinder(CX, CZ, 79, 79, 10.2, WALL_CHISEL)
    g.fill_cylinder(CX, CZ, 79, 79, 7.8, SEA_LIGHT, inner_radius=6.2)

    # Amethyst-blackstone crystalline floor strata in Core
    g.fill_cylinder(CX, CZ, Y_MAIN, Y_MAIN, 11.2, AMETHYST, inner_radius=8.5)
    g.fill_cylinder(CX, CZ, Y_MAIN, Y_MAIN, 13.0, GLASS_PURPLE, inner_radius=11.8)
    g.fill_cylinder(CX, CZ, Y_MAIN - 1, Y_MAIN - 1, 13.0, SEA_LIGHT, inner_radius=11.8)

    # Central Amethyst-Basalt-Crying-Obsidian Crystal Cluster Spire (`R <= 4.8`, floor to ceiling!)
    # + Stepped Basalt-Amethyst Crystal Slopes (`Y=69, 70`) around base for jump-slash & natural vein embedding!
    g.fill_cylinder(CX, CZ, Y_MAIN, 79, 4.4, BASALT)
    g.fill_cylinder(CX, CZ, Y_MAIN + 1, 78, 3.6, WALL_CRYING)
    for y_band in (70, 73, 76):
        g.fill_cylinder(CX, CZ, y_band, y_band, 4.6, AMETHYST, inner_radius=3.5)
        g.fill_cylinder(CX, CZ, y_band + 1, y_band + 1, 4.6, BULB_ON, inner_radius=4.0)
    # Stepped crystal slope skirt around spire (R = 4.4..6.6 at Y=69, R = 4.4..5.6 at Y=70)
    g.fill_cylinder(CX, CZ, Y_MAIN + 1, Y_MAIN + 1, 6.4, BASALT, inner_radius=4.3)
    g.fill_cylinder(CX, CZ, Y_MAIN + 2, Y_MAIN + 2, 5.4, AMETHYST, inner_radius=4.3)

    # 4 Basalt-Amethyst Crystal Vein Pillars in Core (`(56, 56)`, `(71, 71)`, `(56, 71)`, `(71, 56)`)
    for px, pz in ((56, 56), (71, 71), (56, 71), (71, 56)):
        g.fill(px - 1, Y_MAIN, pz - 1, px + 1, 77, pz + 1, BASALT)
        g.fill(px, Y_MAIN, pz, px, 78, pz, WALL_CRYING)
        g.set(px - 1, 71, pz - 1, AMETHYST)
        g.set(px + 1, 71, pz + 1, AMETHYST)
        g.set(px, 72, pz - 1, SEA_LIGHT)
        g.set(px, 72, pz + 1, SEA_LIGHT)
        g.set(px - 1, 72, pz, BULB_ON)
        g.set(px + 1, 72, pz, BULB_ON)

    # =========================================================================
    # 4. FOUR-QUADRANT INTERSECTING VEIN CAVITIES & DIAGONAL TANGENT SECRET DRIFTS
    # =========================================================================
    # 4 Quadrant Intersecting Vein Cavities at (49, 49), (78, 78), (49, 78), (78, 49) — net height 7!
    for qx, qz in ((48, 48), (79, 79), (48, 79), (79, 48)):
        g.fill(qx - 4, Y_MAIN, qz - 4, qx + 4, Y_MAIN, qz + 4, FLOOR_MAIN)
        g.fill(qx - 4, Y_MAIN + 1, qz - 4, qx + 4, Y_MAIN + 7, qz + 4, AIR)
        g.fill(qx - 4, Y_MAIN + 8, qz - 4, qx + 4, Y_MAIN + 8, qz + 4, WALL_CHISEL)
        g.set(qx, Y_MAIN + 8, qz, SEA_LIGHT)
        g.set(qx, Y_MAIN, qz, AMETHYST)
        # Multi-level jump-slash crystal platform + parkour step inside each Quadrant Cavity!
        cx_dir = -1 if qx < 64 else 1
        cz_dir = -1 if qz < 64 else 1
        # Step 1 (Y=69), Step 2 (Y=70), Platform (Y=71) along outer corner of quadrant cavity
        g.fill(qx + 2 * cx_dir, Y_MAIN + 1, qz - 1, qx + 3 * cx_dir, Y_MAIN + 1, qz + 1, AMETHYST)
        g.fill(qx + 2 * cx_dir, Y_MAIN + 1, qz + 2 * cz_dir, qx + 3 * cx_dir, Y_MAIN + 2, qz + 3 * cz_dir, BASALT)
        g.set(qx + 3 * cx_dir, Y_MAIN + 3, qz + 3 * cz_dir, AMETHYST)

    # Oblique / Dogleg Tangent Secret Passages connecting Beam Ring <-> Quadrant Cavities <-> Central Core!
    # (NO straight cardinal cross-hairs through (64,64) — every entry bends obliquely through the Quadrant Cavities!)
    # NW Quadrant connections (+ SE mirror via _carve_sym_col_drift):
    #   Ring North-West (50..54, 39..45) -> NW Cavity (48, 48) -> Core NW oblique mouth (52..56, 51..54)
    _carve_sym_col_drift(g, 50, 39, 54, 46, Y_MAIN, height=5, track_axis="z")
    _carve_sym_col_drift(g, 39, 50, 46, 54, Y_MAIN, height=5, track_axis="x")
    _carve_sym_col_drift(g, 51, 50, 56, 54, Y_MAIN, height=5, track_axis="x")
    # NE Quadrant connections (+ SW mirror via _carve_sym_col_drift):
    _carve_sym_col_drift(g, 73, 39, 77, 46, Y_MAIN, height=5, track_axis="z")
    _carve_sym_col_drift(g, 81, 50, 88, 54, Y_MAIN, height=5, track_axis="x")
    _carve_sym_col_drift(g, 71, 51, 76, 55, Y_MAIN, height=5, track_axis="z")

    # Staggered dipole cover baffles inside Beam Ring & Core rim to prevent >28-block straight tangent chords
    ring_baffles = [
        (61, 38, 62, 40),  # North beamline baffle   (+ S mirror 65..66, 87..89)
        (38, 65, 40, 66),  # West beamline baffle    (+ E mirror 87..89, 61..62)
        (46, 53, 47, 54),  # NW cavity mouth baffle  (+ SE mirror 80..81, 73..74)
        (73, 46, 74, 47),  # NE cavity mouth baffle  (+ SW mirror 53..54, 80..81)
        (59, 50, 60, 52),  # Core NW chord breaker   (+ Core SE mirror 67..68, 75..77)
        (50, 59, 52, 60),  # Core WN chord breaker   (+ Core ES mirror 75..77, 67..68)
        (67, 50, 68, 52),  # Core NE chord breaker   (+ Core SW mirror 59..60, 75..77)
        (50, 67, 52, 68),  # Core WS chord breaker   (+ Core EN mirror 75..77, 59..60)
        (63, 52, 64, 53),  # Core north rim baffle   (+ Core south mirror 63..64, 74..75)
        (52, 63, 53, 64),  # Core west rim baffle    (+ Core east mirror 74..75, 63..64)
    ]
    for bx1, bz1, bx2, bz2 in ring_baffles:
        for ax1, az1, ax2, az2 in ((bx1, bz1, bx2, bz2), (*sym_xz(bx2, bz2), *sym_xz(bx1, bz1))):
            g.fill(ax1, Y_MAIN + 1, az1, ax2, Y_MAIN + 2, az2, WALL_GILDED)
            g.fill(ax1, Y_MAIN + 3, az1, ax2, Y_MAIN + 3, az2, BS_SLAB_BOT)

    # =========================================================================
    # 5. UPPER TANGENT OVERPASS GALLERIES & QUADRANT SNIPER BALCONIES (Y_UP = 74)
    # =========================================================================
    # 6-step climbs from East/West Beam Ring flanks (Y_MAIN=68 -> Y_UP=74) up onto Upper Overpasses!
    _carve_sym_col_drift(g, 33, 55, 39, 59, Y_MAIN, height=5)
    _carve_col_stair_z(g, 34, 37, 55, -1, Y_MAIN, 6, headroom=4)  # climbs Z=55->49 to Y=74 on West-North
    _carve_col_stair_z(g, 90, 93, 72, 1, Y_MAIN, 6, headroom=4)   # climbs Z=72->78 to Y=74 on East-South

    # Upper Overpass Gallery weaving from West-North stair top (34..37, 45..49) -> Gate Q1 Sniper Port (34..42, 34..37)
    # AND inward Core Observation Balcony (51..60, 46..49 -> overlooking NW Cavity & Central Core!)
    # AND cross-arc over North Beamline (42..86,dogleg) to Gate Q2 Sniper Port (85..93, 34..37)!
    _carve_sym_col_drift(g, 34, 34, 38, 49, Y_UP, height=4, floor_blk=FLOOR_MAIN, track_axis="z")
    _carve_sym_col_drift(g, 34, 34, 49, 37, Y_UP, height=4, floor_blk=FLOOR_MAIN, track_axis="x")
    _carve_sym_col_drift(g, 46, 37, 50, 49, Y_UP, height=4, floor_blk=FLOOR_MAIN, track_axis="z")
    # Balcony overlooking Central Core NW/SE rim (Y_UP=74, ceiling Y=78 -> net height 4!)
    _carve_sym_col_drift(g, 50, 48, 59, 51, Y_UP, height=4, floor_blk=FLOOR_MAIN, track_axis="x")
    g.fill(52, Y_UP + 1, 51, 57, 77, 52, AIR)
    g.fill(52, Y_UP + 1, 51, 57, Y_UP + 1, 51, BARS)
    g.fill(70, Y_UP + 1, 75, 75, 77, 76, AIR)
    g.fill(70, Y_UP + 1, 76, 75, Y_UP + 1, 76, BARS)

    # Connect across to NE Gate Q2 Sniper Port (85..93, 34..37, Y_UP=74) & SW Gate Q3 Sniper Port via dogleg chicane!
    _carve_sym_col_drift(g, 56, 43, 60, 49, Y_UP, height=4, floor_blk=FLOOR_MAIN, track_axis="z")
    _carve_sym_col_drift(g, 57, 43, 71, 46, Y_UP, height=4, floor_blk=FLOOR_MAIN, track_axis="x")
    _carve_sym_col_drift(g, 69, 43, 78, 47, Y_UP, height=4, floor_blk=FLOOR_MAIN, track_axis="x")
    _carve_sym_col_drift(g, 76, 34, 80, 48, Y_UP, height=4, floor_blk=FLOOR_MAIN, track_axis="z")
    _carve_sym_col_drift(g, 77, 34, 93, 37, Y_UP, height=4, floor_blk=FLOOR_MAIN, track_axis="x")

    # =========================================================================
    # 6. NORTH & SOUTH BASES (Y_BASE = 75) + FAST-OUT PHASE-EJECTION CHUTES
    # =========================================================================
    north_base = Prefabs.build_faction_base(
        g, "north", 55, Y_BASE, 6, 72, 20,
        exit_facing="south",
        wall_block=WALL_MAIN,
        rib_block=WALL_CHISEL,
        floor_block=FLOOR_MAIN,
        ceiling_light=SEA_LIGHT,
    )
    east_base = Prefabs.build_faction_base(
        g, "east", 55, Y_BASE, 107, 72, 121,
        exit_facing="north",
        wall_block=WALL_MAIN,
        rib_block=WALL_CHISEL,
        floor_block=FLOOR_MAIN,
        ceiling_light=SEA_LIGHT,
    )

    # --- FAST-OUT TANGENT PHASE-EJECTION CHUTES (Y_BASE=75 -> 7-block drop onto Y_MAIN=68 Beam Ring!) ---
    # North Cyan Fast-Out: exits North Base South door (X=62..64, Z=20, Y=75) -> doglegs West to (56..59, 26..36)
    # -> drops 7 blocks right onto Beam Ring inner shock pad (55..59, 37..41, Y_MAIN=68)!
    _carve_sym_col_drift(g, 61, 20, 65, 29, Y_BASE, height=4, track_axis="z")
    _carve_sym_col_drift(g, 56, 26, 65, 29, Y_BASE, height=4, track_axis="x")
    _carve_sym_col_drift(g, 56, 26, 59, 37, Y_BASE, height=4, track_axis="z")
    g.fill(62, Y_BASE + 1, 20, 64, Y_BASE + 3, 21, AIR)
    g.fill(63, Y_BASE + 1, 106, 65, Y_BASE + 3, 107, AIR)

    for (lx1, lz1, lx2, lz2), (ch_x1, ch_z1, ch_x2, ch_z2) in (
        ((55, 37, 60, 41), (56, 36, 59, 38)),
        ((*sym_xz(60, 41), *sym_xz(55, 37)), (*sym_xz(59, 38), *sym_xz(56, 36))),
    ):
        g.fill(lx1, Y_MAIN, lz1, lx2, Y_MAIN, lz2, AMETHYST)
        g.fill(lx1, Y_MAIN + 1, lz1, lx2, 78, lz2, AIR)
        g.fill(lx1, 79, lz1, lx2, 79, lz2, WALL_CHISEL)
        g.set((lx1 + lx2) // 2, 79, (lz1 + lz2) // 2, SEA_LIGHT)
        g.fill(ch_x1, Y_BASE + 1, ch_z1, ch_x2, 78, ch_z2, AIR)

    # =========================================================================
    # 7. SLOW-BACK U-SWITCHBACK RETURN THROATS & 4 INTERLOCKED PHASE-SECTOR GATES
    # =========================================================================
    # Gates:
    #   - Q1 (`g0`, NW, open,  interlock="g1"): Z=32, X=39..42 (Y=69..72)
    #   - Q2 (`g1`, NE, close, interlock="g0"): Z=32, X=85..88 (Y=69..72)
    #   - Q4 (`g2`, SE, open,  interlock="g3"): Z=95, X=85..88 (Y=69..72) [sym of Q1]
    #   - Q3 (`g3`, SW, close, interlock="g2"): Z=95, X=39..42 (Y=69..72) [sym of Q2]

    # --- Q1 (NW) & Sym Q4 (SE) Return Throat + U-Switchback Uphill Climb (Y=68 -> Y=75) ---
    # Exits Beam Ring NW at (43..47, 38..44) -> jogs West to (38..43, 24..40) through Gate Q1 (Z=32)!
    _carve_sym_col_drift(g, 42, 38, 47, 45, Y_MAIN, height=5, track_axis="z")
    _carve_sym_col_drift(g, 38, 23, 43, 41, Y_MAIN, height=5, track_axis="z")
    # U-turn West at Z=23..27 -> climb 7 steps South along X=28..31 from Z=25 -> Z=32 (Y=68 -> Y=75) -> blind dogleg East into Base West wall!
    _carve_sym_col_drift(g, 28, 22, 39, 26, Y_MAIN, height=5, track_axis="x")
    _carve_col_stair_z(g, 28, 31, 26, 1, Y_MAIN, 7, headroom=4)
    _carve_col_stair_z(g, 96, 99, 101, -1, Y_MAIN, 7, headroom=4)
    # Blind chicane at Y_BASE=75 into Base West wall (X=55, Z=12..14)
    _carve_sym_col_drift(g, 28, 33, 39, 36, Y_BASE, height=4) if False else None
    # Note: keep Y_BASE return north of Z=23 (`Z=11..22`) so it stays 100% separate from Y_UP=74 sniper balcony at Z=34..37!
    # Wait: stair climbed Z=26 -> Z=33; let's instead climb East along Z=15..18 from X=31 -> X=38 (`Y=68 -> Y=75`)!
    # First seal that temporary Z=26..33 stair box cleanly back to BASALT, and carve clean North-West U-turn at Z=14..23!
    g.fill(27, Y_MAIN, 26, 32, 81, 34, BASALT)
    g.fill(95, Y_MAIN, 93, 100, 81, 101, BASALT)
    _carve_sym_col_drift(g, 28, 14, 32, 26, Y_MAIN, height=5, track_axis="z")
    _carve_col_stair_x(g, 14, 17, 32, 1, Y_MAIN, 7, headroom=4)   # climbs X=32->39 at Z=14..17 to Y=75!
    _carve_col_stair_x(g, 110, 113, 95, -1, Y_MAIN, 7, headroom=4)
    _carve_sym_col_drift(g, 39, 8, 44, 17, Y_BASE, height=4, track_axis="z")
    _carve_sym_col_drift(g, 41, 8, 55, 11, Y_BASE, height=4, track_axis="x")
    g.fill(54, Y_BASE + 1, 9, 56, Y_BASE + 3, 11, AIR)
    g.fill(71, Y_BASE + 1, 116, 73, Y_BASE + 3, 118, AIR)

    # --- Q2 (NE) & Sym Q3 (SW) Return Throat + U-Switchback Uphill Climb (Y=68 -> Y=75) ---
    _carve_sym_col_drift(g, 80, 38, 85, 45, Y_MAIN, height=5, track_axis="z")
    _carve_sym_col_drift(g, 84, 23, 89, 41, Y_MAIN, height=5, track_axis="z")
    _carve_sym_col_drift(g, 88, 22, 99, 26, Y_MAIN, height=5, track_axis="x")
    _carve_sym_col_drift(g, 95, 14, 99, 26, Y_MAIN, height=5, track_axis="z")
    _carve_col_stair_x(g, 14, 17, 95, -1, Y_MAIN, 7, headroom=4)  # climbs X=95->88 at Z=14..17 to Y=75!
    _carve_col_stair_x(g, 110, 113, 32, 1, Y_MAIN, 7, headroom=4)
    _carve_sym_col_drift(g, 83, 14, 88, 20, Y_BASE, height=4, track_axis="z")
    _carve_sym_col_drift(g, 72, 16, 86, 19, Y_BASE, height=4, track_axis="x")
    g.fill(71, Y_BASE + 1, 16, 73, Y_BASE + 3, 18, AIR)
    g.fill(54, Y_BASE + 1, 109, 56, Y_BASE + 3, 111, AIR)

    # Staggered dipole cover baffles inside Beam Ring, Throats & Core rim (placed AFTER return throats so never overwritten!)
    ring_baffles = [
        (61, 38, 62, 40),  # North beamline baffle   (+ S mirror 65..66, 87..89)
        (38, 65, 40, 66),  # West beamline baffle    (+ E mirror 87..89, 61..62)
        (41, 41, 43, 42),  # Q1 throat mouth chicane (+ Q4 mirror 84..86, 85..86)
        (84, 41, 86, 42),  # Q2 throat mouth chicane (+ Q3 mirror 41..43, 85..86)
        (51, 38, 52, 39),  # NW ring chord baffle    (+ SE mirror 75..76, 88..89)
        (38, 51, 39, 52),  # WN ring chord baffle    (+ ES mirror 88..89, 75..76)
        (75, 38, 76, 39),  # NE ring chord baffle    (+ SW mirror 51..52, 88..89)
        (88, 51, 89, 52),  # EN ring chord baffle    (+ WS mirror 38..39, 75..76)
        (46, 53, 47, 54),  # NW cavity mouth baffle  (+ SE mirror 80..81, 73..74)
        (73, 46, 74, 47),  # NE cavity mouth baffle  (+ SW mirror 53..54, 80..81)
        (59, 50, 60, 52),  # Core NW chord breaker   (+ Core SE mirror 67..68, 75..77)
        (50, 59, 52, 60),  # Core WN chord breaker   (+ Core ES mirror 75..77, 67..68)
        (67, 50, 68, 52),  # Core NE chord breaker   (+ Core SW mirror 59..60, 75..77)
        (50, 67, 52, 68),  # Core WS chord breaker   (+ Core EN mirror 75..77, 59..60)
        (63, 52, 64, 53),  # Core north rim baffle   (+ Core south mirror 63..64, 74..75)
        (52, 63, 53, 64),  # Core west rim baffle    (+ Core east mirror 74..75, 63..64)
    ]
    for bx1, bz1, bx2, bz2 in ring_baffles:
        for ax1, az1, ax2, az2 in ((bx1, bz1, bx2, bz2), (*sym_xz(bx2, bz2), *sym_xz(bx1, bz1))):
            g.fill(ax1, Y_MAIN + 1, az1, ax2, Y_MAIN + 2, az2, WALL_GILDED)
            g.fill(ax1, Y_MAIN + 3, az1, ax2, Y_MAIN + 3, az2, BS_SLAB_BOT)

    # Solid Phase-Sector Gate Frames + Upper Y_UP=74 Wind-Charge Shooting Embrasures overlooking all 4 Gates!
    for gz, gx1, gx2, sz1, sz2, rail_z in (
        (32, 39, 42, 33, 35, 34),
        (32, 85, 88, 33, 35, 34),
        (95, 85, 88, 92, 94, 93),
        (95, 39, 42, 92, 94, 93),
    ):
        g.fill(gx1 - 1, Y_MAIN + 1, gz, gx2 + 1, Y_MAIN + 5, gz, WALL_GILDED)
        g.fill(gx1, Y_MAIN + 1, gz, gx2, Y_MAIN + 4, gz, AIR)
        # Open shooting & sightline port from Y_UP=74 Sniper Gallery down onto the gate & lodestone!
        g.fill(gx1, Y_MAIN + 4, sz1, gx2, Y_UP + 2, sz2, AIR)
        g.fill(gx1, Y_UP + 1, rail_z, gx2, Y_UP + 1, rail_z, BS_WALL)

    # Install 4 Interlocked Phase-Sector Gates (Q1 <-> Q2, Q4 <-> Q3; initial mask = 5)
    gate_q1 = Prefabs.install_gate_portal(
        g, "g0", "Q1", "north", 0,
        AABB(39, Y_MAIN + 1, 32, 42, Y_MAIN + 4, 32),
        [
            ("in",  (38, Y_MAIN + 2, 33), (38, Y_MAIN + 3, 33), (39.2, Y_MAIN + 3.1, 33.5)),
            ("out", (43, Y_MAIN + 2, 31), (43, Y_MAIN + 3, 31), (41.9, Y_MAIN + 3.1, 30.8)),
            ("sky", (42, Y_UP + 1, 33),   (42, Y_UP + 2, 33),   (42.5, Y_UP + 2.3, 34.3)),
        ],
        initial_open=True,
        interlock_peer="g1",
    )
    gate_q2 = Prefabs.install_gate_portal(
        g, "g1", "Q2", "north", 1,
        AABB(85, Y_MAIN + 1, 32, 88, Y_MAIN + 4, 32),
        [
            ("in",  (89, Y_MAIN + 2, 33), (89, Y_MAIN + 3, 33), (87.9, Y_MAIN + 3.1, 33.5)),
            ("out", (84, Y_MAIN + 2, 31), (84, Y_MAIN + 3, 31), (85.2, Y_MAIN + 3.1, 30.8)),
            ("sky", (85, Y_UP + 1, 33),   (85, Y_UP + 2, 33),   (85.5, Y_UP + 2.3, 34.3)),
        ],
        initial_open=False,
        interlock_peer="g0",
    )
    gate_q4 = Prefabs.install_gate_portal(
        g, "g2", "Q4", "east", 2,
        AABB(85, Y_MAIN + 1, 95, 88, Y_MAIN + 4, 95),
        [
            ("in",  (89, Y_MAIN + 2, 94), (89, Y_MAIN + 3, 94), (87.9, Y_MAIN + 3.1, 94.5)),
            ("out", (84, Y_MAIN + 2, 96), (84, Y_MAIN + 3, 96), (85.2, Y_MAIN + 3.1, 97.2)),
            ("sky", (85, Y_UP + 1, 94),   (85, Y_UP + 2, 94),   (85.5, Y_UP + 2.3, 93.7)),
        ],
        initial_open=True,
        interlock_peer="g3",
    )
    gate_q3 = Prefabs.install_gate_portal(
        g, "g3", "Q3", "east", 3,
        AABB(39, Y_MAIN + 1, 95, 42, Y_MAIN + 4, 95),
        [
            ("in",  (38, Y_MAIN + 2, 94), (38, Y_MAIN + 3, 94), (39.2, Y_MAIN + 3.1, 94.5)),
            ("out", (43, Y_MAIN + 2, 96), (43, Y_MAIN + 3, 96), (41.9, Y_MAIN + 3.1, 97.2)),
            ("sky", (42, Y_UP + 1, 94),   (42, Y_UP + 2, 94),   (42.5, Y_UP + 2.3, 93.7)),
        ],
        initial_open=False,
        interlock_peer="g2",
    )

    # =========================================================================
    # 8. MONSTER TIDE PORTALS (WEST <-> EAST TANGENT BEAM INJECTORS)
    # =========================================================================
    _carve_sym_col_drift(g, 28, 61, 38, 66, Y_MAIN, height=5, track_axis="x")
    for px, pz in ((30, 63), (97, 64)):
        g.fill(px - 1, Y_MAIN, pz - 2, px + 1, Y_MAIN, pz + 2, "minecraft:red_concrete")
        g.set(px, Y_MAIN, pz, SEA_LIGHT)

    tide = TideSpec(
        portal_0=PortalSpec(spawn_pos=(30, Y_MAIN + 1, 63), exit_pos=(97, Y_MAIN + 1, 64)),
        portal_1=PortalSpec(spawn_pos=(97, Y_MAIN + 1, 64), exit_pos=(30, Y_MAIN + 1, 63)),
        spawn_interval_ticks=8,
    )

    # =========================================================================
    # 9. EMBEDDED AMETHYST-BASALT CRYSTAL VEIN ORES (100% >= 4..5 SOLID FACES!)
    # =========================================================================
    ores: list[OreNodeSpec] = []

    # A. 16 Rich Ores embedded naturally into:
    #    - Central Amethyst-Basalt-Obsidian Crystal Cluster Slopes (8 ores)
    #    - 4 Basalt-Amethyst Crystal Vein Pillars in Core (8 ores)
    rich_half_specs = [
        # 4 Central Crystal Cluster Slope Veins (+ 4 sym = 8)
        (63, Y_MAIN + 2, 59, (0, 0, -1), BASALT, AMETHYST),
        (68, Y_MAIN + 2, 63, (1, 0, 0),  BASALT, AMETHYST),
        (60, Y_MAIN + 1, 60, (-1, 0, 0), BASALT, WALL_CRYING),
        (67, Y_MAIN + 1, 60, (0, 0, -1), BASALT, WALL_CRYING),
        # 4 Basalt-Amethyst Vein Pillar Niches (+ 4 sym = 8) -> Total 16 Rich Ores!
        (56, Y_MAIN + 2, 57, (0, 0, 1),  BASALT, AMETHYST),
        (57, Y_MAIN + 1, 56, (1, 0, 0),  BASALT, WALL_CRYING),
        (56, Y_MAIN + 2, 70, (0, 0, -1), BASALT, AMETHYST),
        (57, Y_MAIN + 1, 71, (1, 0, 0),  BASALT, WALL_CRYING),
    ]
    for ox, oy, oz, (edx, edy, edz), h_blk, a_blk in rich_half_specs:
        Prefabs.embed_ore_pocket(g, ox, oy, oz, (edx, edy, edz), "minecraft:deepslate_emerald_ore", h_blk, a_blk)
        ores.append(OreNodeSpec("rich", (ox, oy, oz)))
        sox, soz = sym_xz(ox, oz)
        Prefabs.embed_ore_pocket(g, sox, oy, soz, (-edx, edy, -edz), "minecraft:deepslate_emerald_ore", h_blk, a_blk)
        ores.append(OreNodeSpec("rich", (sox, oy, soz)))

    # B. 16 Side Ores embedded naturally into:
    #    - 8 Lateral Beam-Ring Cover Alcoves (8 ores)
    #    - 4 Quadrant Intersecting Vein Cavities (4 ores)
    #    - Upper Y_UP=74 Overpass Galleries (4 ores)
    side_half_specs = [
        # 4 Lateral Beam-Ring Cover Alcove Veins (+ 4 sym = 8)
        (91, Y_MAIN + 2, 50, (-1, 0, 0), WALL_MAIN, AMETHYST),
        (75, Y_MAIN + 2, 34, (0, 0, 1),  WALL_MAIN, AMETHYST),
        (52, Y_MAIN + 2, 34, (0, 0, 1),  WALL_MAIN, AMETHYST),
        (36, Y_MAIN + 2, 50, (1, 0, 0),  WALL_MAIN, AMETHYST),
        # 2 Quadrant Vein Cavity Crystal Wall Pockets (+ 2 sym = 4)
        (48, Y_MAIN + 2, 43, (0, 0, 1),  BASALT, AMETHYST),
        (84, Y_MAIN + 2, 48, (-1, 0, 0), BASALT, AMETHYST),
        # 2 Upper Y_UP=74 Overpass Gallery Wall Veins (+ 2 sym = 4) -> Total 16 Side Ores!
        (54, Y_UP + 2, 47, (0, 0, 1),    WALL_MAIN, AMETHYST),
        (64, Y_UP + 2, 42, (0, 0, 1),    WALL_MAIN, AMETHYST),
    ]
    for ox, oy, oz, (edx, edy, edz), h_blk, a_blk in side_half_specs:
        Prefabs.embed_ore_pocket(g, ox, oy, oz, (edx, edy, edz), "minecraft:deepslate_iron_ore", h_blk, a_blk)
        ores.append(OreNodeSpec("side", (ox, oy, oz)))
        sox, soz = sym_xz(ox, oz)
        Prefabs.embed_ore_pocket(g, sox, oy, soz, (-edx, edy, -edz), "minecraft:deepslate_iron_ore", h_blk, a_blk)
        ores.append(OreNodeSpec("side", (sox, oy, soz)))

    # =========================================================================
    # 10. MIDGROUND EXCLUSIVE MECHANISM: `collider_phase_resonance`
    # =========================================================================
    cherenkov_cmds = [
        "execute positioned 64.0 72.0 64.0 run playsound minecraft:block.beacon.power_select master @a[distance=..110] ~ ~ ~ 1.0 1.3",
        "particle minecraft:reverse_portal 64.0 72.0 64.0 8 2.5 8 0.08 120 force",
        "particle minecraft:end_rod 64.0 71.0 64.0 10 1.8 10 0.04 80 force",
        "execute positioned 64.0 70.0 64.0 as @a[tag=mtg.play,gamemode=!spectator,distance=..15] run effect give @s minecraft:glowing 3 0 false",
        'tellraw @a[tag=mtg.play] {"text":"[量子对撞环] 切伦科夫谐振脉冲触发！中央矿核玩家显形，紫晶矿脉谐振催熟！","color":"light_purple"}',
    ]
    for i in range(1, 17):
        cherenkov_cmds.append(
            f"execute if score #rich{i} mt.ore matches 0.. store result score #rich{i} mt.ore run function mtgame:ore/choose/rich"
        )

    midground_hook = MidgroundHookSpec(
        name="collider_phase_resonance",
        description="30秒四象限相位轮转束流加速 + 中央紫晶黑曜石矿核切伦科夫共鸣显形与富矿谐振催熟",
        load_cmds=[
            "scoreboard objectives add mt.col_clk dummy",
            "scoreboard players set #phase_tick mt.col_clk 0",
        ],
        reset_cmds=[
            "scoreboard players set #phase_tick mt.col_clk 0",
        ],
        tick_cmds=[
            "execute if score #phase mtg.match matches 1 run scoreboard players add #phase_tick mt.col_clk 1",
            "execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 600.. run scoreboard players set #phase_tick mt.col_clk 0",
            "execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 1 run function mtgame:maps/collider/hazard/phase_nw",
            "execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 151 run function mtgame:maps/collider/hazard/phase_ne",
            "execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 301 run function mtgame:maps/collider/hazard/phase_se",
            "execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 451 run function mtgame:maps/collider/hazard/phase_sw",
            "execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 1..150 as @a[tag=mtg.play,gamemode=!spectator,x=32,y=68,z=32,dx=32,dy=6,dz=32] run effect give @s minecraft:speed 2 0 true",
            "execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 151..300 as @a[tag=mtg.play,gamemode=!spectator,x=64,y=68,z=32,dx=32,dy=6,dz=32] run effect give @s minecraft:speed 2 0 true",
            "execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 301..450 as @a[tag=mtg.play,gamemode=!spectator,x=64,y=68,z=64,dx=32,dy=6,dz=32] run effect give @s minecraft:speed 2 0 true",
            "execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 451..599 as @a[tag=mtg.play,gamemode=!spectator,x=32,y=68,z=64,dx=32,dy=6,dz=32] run effect give @s minecraft:speed 2 0 true",
            "execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 590 run function mtgame:maps/collider/hazard/cherenkov_pulse",
        ],
        extra_functions={
            "phase_nw": [
                "execute positioned 40.5 71.0 32.5 run playsound minecraft:block.amethyst_block.chime master @a[distance=..90] ~ ~ ~ 0.9 1.2",
                "particle minecraft:end_rod 48.0 71.0 48.0 5 1.2 5 0.03 40 force",
                "particle minecraft:electric_spark 48.0 70.5 48.0 6 1.2 6 0.04 45 force",
            ],
            "phase_ne": [
                "execute positioned 86.5 71.0 32.5 run playsound minecraft:block.amethyst_block.chime master @a[distance=..90] ~ ~ ~ 0.9 1.35",
                "particle minecraft:end_rod 79.0 71.0 48.0 5 1.2 5 0.03 40 force",
                "particle minecraft:electric_spark 79.0 70.5 48.0 6 1.2 6 0.04 45 force",
            ],
            "phase_se": [
                "execute positioned 86.5 71.0 95.5 run playsound minecraft:block.amethyst_block.chime master @a[distance=..90] ~ ~ ~ 0.9 1.5",
                "particle minecraft:end_rod 79.0 71.0 79.0 5 1.2 5 0.03 40 force",
                "particle minecraft:electric_spark 79.0 70.5 79.0 6 1.2 6 0.04 45 force",
            ],
            "phase_sw": [
                "execute positioned 40.5 71.0 95.5 run playsound minecraft:block.amethyst_block.chime master @a[distance=..90] ~ ~ ~ 0.9 1.1",
                "particle minecraft:end_rod 48.0 71.0 79.0 5 1.2 5 0.03 40 force",
                "particle minecraft:electric_spark 48.0 70.5 79.0 6 1.2 6 0.04 45 force",
            ],
            "cherenkov_pulse": cherenkov_cmds,
        },
    )

    spec = MapSpec(
        map_id=5,
        slug="collider",
        display_name="量子对撞环",
        subtitle="紧凑环形束流道 · 四象限交叉矿脉腔/切线暗道跳台/紫晶黑曜石矿核",
        bounds=bounds,
        north_base=north_base,
        east_base=east_base,
        ore_nodes=ores,
        gates=[gate_q1, gate_q2, gate_q4, gate_q3],
        tide=tide,
        midground_hook=midground_hook,
    )
    return g, spec


def main() -> None:
    print("[Map 5: collider] Building compact annular beamline tunnel & amethyst vein core for 量子对撞环...")
    grid, spec = build_collider_map()
    print("[Map 5: collider] Compiling, validating strict architectural/ore redlines, and baking flow-field...")
    result = compile_and_install_map(grid, spec)
    print("\n=== MAP 5 (collider / 量子对撞环) REFACTORED & INSTALLED ===")
    for k, v in result.items():
        print(f"  {k}: {v}")


if __name__ == "__main__":
    main()
