"""
Refactored Map 4 Builder — `cryolab` (「超导磁浮所」 / Compact Underground Polar Drilling & Maglev Station)

Overhauled Spatial & Tactical Architecture (Abolishing Giant Dark White-Box Halls & Flat Ice-Pond Ores):
  - Compact Bright Underground Polar Drilling Station (Net Height 5..11 Blocks, Strictly <= 12!):
      * Three-lane interwoven experiment & drilling drifts (net height 5..6 blocks) with dense
        `sea_lantern` & `pearlescent_froglight` overhead/subfloor lighting — bright, crisp, zero dark roofs!
      * Compact tiered Central Polar Drill Cavity (X=50..77, Z=52..75, net height 9..11 blocks <= 12)
        centered around a solid Cryo-Drill Head & 4 Glacial Quartz-Ice Crystal Cluster Outcrops.
  - Segmented Chicane Blue-Ice Maglev Slide Tracks:
      * Curved/dogleg `blue_ice` tracks bordered by quartz/iron-bar guardrails with deliberate
        mid-track lane-switch jump openings into cross-drifts & parkour ledges.
  - 3D Embedded Frozen Rock & Quartz Condenser Crystal Ore Veins (100% >= 4..5 Solid Faces):
      * All 16 Rich Ores are embedded into frozen rock walls, packed-ice strata, and quartz
        condenser crystal clusters at multi-level heights (ZERO bare 1x1 flat-ground ores!).
      * All 16 Side Ores are embedded into frost-vein pockets along the chicane drilling drifts
        and upper Y=75 condenser observation galleries.
  - Observation Windows, High-Low Cover & 4 Interlocked EM Gates (W1<->W2, E1<->E2):
      * Partition walls feature `cyan_stained_glass` & `iron_bars` observation windows for cross-lane recon.
      * Upper Y=75 shooting ports overlook all 4 interlocked EM gates for Wind-Charge remote crushes.
  - Exact 180-Degree Point Symmetry `(x, z) <-> (127 - x, 127 - z)` around `(64.0, 64.0)`.
"""
from __future__ import annotations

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
QUARTZ = "minecraft:smooth_quartz"
Q_BRICK = "minecraft:quartz_bricks"
Q_PILLAR = "minecraft:quartz_pillar"
Q_SLAB_BOT = "minecraft:smooth_quartz_slab[type=bottom,waterlogged=false]"
Q_WALL = "minecraft:Polished_deepslate_wall".replace("Polished", "polished")
IRON = "minecraft:iron_block"
TILE = "minecraft:deepslate_tiles"
CHISEL_DS = "minecraft:chiseled_deepslate"
POL_DS = "minecraft:polished_deepslate"
DEEPSLATE = "minecraft:deepslate"
BLUE_ICE = "minecraft:blue_ice"
PACKED_ICE = "minecraft:packed_ice"
SEA_LIGHT = "minecraft:sea_lantern"
PEARL_LIGHT = "minecraft:pearlescent_froglight"
GLASS_CYAN = "minecraft:cyan_stained_glass"
GLASS_LBLUE = "minecraft:light_blue_stained_glass"
BARS = "minecraft:iron_bars"
END_ROD = "minecraft:end_rod[facing=up]"

Y_PIT = 68   # Central Polar Drill Cavity lower floor (feet 69)
Y_MAIN = 70  # Main 3-lane interwoven polar drilling tunnels (feet 71)
Y_UP = 75    # Upper Condenser Observation Galleries & Sniper Ports (feet 76)
Y_BASE = 75  # West Cyan & East Orange Control Bases (feet 76)


def sym_xz(x: int, z: int) -> tuple[int, int]:
    return 127 - x, 127 - z


def _carve_polar_drift(
    g: VoxelGrid,
    x1: int,
    z1: int,
    x2: int,
    z2: int,
    y_floor: int,
    height: int = 5,
    floor_blk: str = TILE,
    ice_axis: str = "",
    ceil_blk: str = QUARTZ,
    light_blk: str = SEA_LIGHT,
) -> None:
    """Carves a bright, ribbed underground polar drilling tunnel with optional segmented blue-ice track."""
    if x1 > x2:
        x1, x2 = x2, x1
    if z1 > z2:
        z1, z2 = z2, z1
    g.fill(x1, y_floor, z1, x2, y_floor, z2, floor_blk)
    g.fill(x1, y_floor + 1, z1, x2, y_floor + height, z2, AIR)
    g.fill(x1, y_floor + height + 1, z1, x2, y_floor + height + 1, z2, ceil_blk)

    if ice_axis == "x" and z2 - z1 >= 2:
        zm = (z1 + z2) // 2
        g.fill(x1, y_floor, zm - 1, x2, y_floor, zm + 1, BLUE_ICE) if (z2 - z1 >= 4) else g.fill(x1, y_floor, zm, x2, y_floor, zm, BLUE_ICE)
        for x in range(x1, x2 + 1):
            if (x - x1) % 4 == 1:
                g.set(x, y_floor + height + 1, zm, light_blk)
                if x1 < x < x2:
                    g.fill(x, y_floor + height, z1, x, y_floor + height, z2, Q_BRICK)
                    g.set(x, y_floor + height, zm, PEARL_LIGHT)
    elif ice_axis == "z" and x2 - x1 >= 2:
        xm = (x1 + x2) // 2
        g.fill(xm - 1, y_floor, z1, xm + 1, y_floor, z2, PACKED_ICE) if (x2 - x1 >= 4) else g.fill(xm, y_floor, z1, xm, y_floor, z2, PACKED_ICE)
        for z in range(z1, z2 + 1):
            if (z - z1) % 4 == 1:
                g.set(xm, y_floor + height + 1, z, light_blk)
                if z1 < z < z2:
                    g.fill(x1, y_floor + height, z, x2, y_floor + height, z, Q_BRICK)
                    g.set(xm, y_floor + height, z, PEARL_LIGHT)
    else:
        xm, zm = (x1 + x2) // 2, (z1 + z2) // 2
        g.set(xm, y_floor, zm, GLASS_CYAN)
        g.set(xm, y_floor - 1, zm, light_blk)
        g.set(xm, y_floor + height + 1, zm, PEARL_LIGHT)


def _carve_sym_drift(
    g: VoxelGrid,
    x1: int,
    z1: int,
    x2: int,
    z2: int,
    y_floor: int,
    height: int = 5,
    floor_blk: str = TILE,
    ice_axis: str = "",
    ceil_blk: str = QUARTZ,
) -> None:
    _carve_polar_drift(g, x1, z1, x2, z2, y_floor, height, floor_blk, ice_axis, ceil_blk, SEA_LIGHT)
    sx1, sz1 = sym_xz(x1, z1)
    sx2, sz2 = sym_xz(x2, z2)
    _carve_polar_drift(g, sx1, sz1, sx2, sz2, y_floor, height, floor_blk, ice_axis, ceil_blk, SEA_LIGHT)


def _carve_polar_stair_x(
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
        g.fill(x, yf, z1, x, yf, z2, TILE)
        g.fill(x, yf + 1, z1, x, yf + headroom, z2, AIR)
        g.fill(x, yf + headroom + 1, z1, x, yf + headroom + 1, z2, QUARTZ)
        g.set(x, yf, zm, GLASS_LBLUE)
        g.set(x, yf - 1, zm, SEA_LIGHT if (i % 2 == 0) else PACKED_ICE)
        if i % 2 == 0:
            g.set(x, yf + headroom + 1, zm, PEARL_LIGHT)
        if i > 0:
            g.fill(x - x_dir, yf + 1, z1, x - x_dir, yf + headroom, z2, AIR)


def _carve_polar_stair_z(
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
        g.fill(x1, yf, z, x2, yf, z, TILE)
        g.fill(x1, yf + 1, z, x2, yf + headroom, z, AIR)
        g.fill(x1, yf + headroom + 1, z, x2, yf + headroom + 1, z, QUARTZ)
        g.set(xm, yf, z, GLASS_LBLUE)
        g.set(xm, yf - 1, z, SEA_LIGHT if (i % 2 == 0) else PACKED_ICE)
        if i % 2 == 0:
            g.set(xm, yf + headroom + 1, z, PEARL_LIGHT)
        if i > 0:
            g.fill(x1, yf + 1, z - z_dir, x2, yf + headroom, z - z_dir, AIR)


def build_cryolab_arena() -> tuple[VoxelGrid, MapSpec]:
    bounds = ArenaBounds(0, 62, 12, 127, 85, 115)
    g = VoxelGrid(bounds, default_block=AIR)

    # =========================================================================
    # 1. SOLID POLAR ICE-ROCK BEDROCK MASS (100% SEALED WITH OUTER AIR MARGIN)
    # =========================================================================
    g.fill(2, 64, 14, 125, 83, 113, POL_DS)
    g.fill(4, 65, 16, 123, 82, 111, Q_BRICK)

    # =========================================================================
    # 2. COMPACT BRIGHT CENTRAL POLAR DRILL CAVITY (X=49..78, Z=51..76, NET HEIGHT <= 11!)
    # =========================================================================
    # Outer rim shelf at Y_MAIN=70 (ceiling Y=78 -> net height 7!)
    g.fill(49, Y_MAIN, 51, 78, Y_MAIN, 76, TILE)
    g.fill(49, Y_MAIN + 1, 51, 78, 78, 76, AIR)
    g.fill(49, 79, 51, 78, 79, 76, QUARTZ)
    # Inner stepped Cryo-Drill Basin (X=53..74, Z=55..72, floor Y_PIT=68, ceiling Y=79 -> max net height 10..11 <= 12!)
    g.fill(53, Y_PIT, 55, 74, Y_PIT, 72, PACKED_ICE)
    g.fill(53, Y_PIT + 1, 55, 74, 78, 72, AIR)
    # Double-layer cyan-glass cryo floor conduits over sea lanterns & blue ice
    for gx in range(55, 73, 4):
        g.fill(gx, Y_PIT, 56, gx, Y_PIT, 71, GLASS_CYAN)
        g.fill(gx, Y_PIT - 1, 56, gx, Y_PIT - 1, 71, SEA_LIGHT)
    # Step ramps on all 4 sides between Y_PIT=68 and Y_MAIN=70 rim shelf (1-block intermediate step at Y=69)
    g.fill(52, 69, 56, 52, 69, 71, QUARTZ)
    g.fill(75, 69, 56, 75, 69, 71, QUARTZ)
    g.fill(56, 69, 54, 71, 69, 54, QUARTZ)
    g.fill(56, 69, 73, 71, 69, 73, QUARTZ)
    g.fill(52, 70, 56, 52, 75, 71, AIR)
    g.fill(75, 70, 56, 75, 75, 71, AIR)
    g.fill(56, 70, 54, 71, 75, 54, AIR)
    g.fill(56, 70, 73, 71, 75, 73, AIR)

    # Vaulted white/iron overhead arch ribs & bright pearlescent light strips across Central Cavity (Y=78..79)
    for rx in range(52, 77, 4):
        g.fill(rx, 78, 51, rx, 78, 76, IRON)
        for lz in (53, 58, 63, 64, 69, 74):
            g.set(rx, 78, lz, PEARL_LIGHT if (lz % 2 == 0) else SEA_LIGHT)

    # Central Superconducting Cryo-Drill Head & Glacial Quartz-Ice Column (X=61..66, Z=61..66, floor to ceiling!)
    g.fill(61, Y_PIT, 61, 66, 79, 66, Q_BRICK)
    g.fill(62, Y_PIT + 1, 61, 65, 77, 66, BLUE_ICE)
    g.fill(61, Y_PIT + 1, 62, 66, 77, 65, PACKED_ICE)
    for yc in (70, 73, 76):
        g.fill(61, yc, 61, 66, yc, 66, IRON)
        g.set(61, yc, 63, SEA_LIGHT)
        g.set(66, yc, 64, SEA_LIGHT)
        g.set(63, yc, 61, SEA_LIGHT)
        g.set(64, yc, 66, SEA_LIGHT)

    # 4 Glacial Quartz-Ice Crystal Cluster Outcrops inside the Drill Cavity (PVP cover + 3D embedded ore hosts!)
    for px, pz in ((56, 58), (71, 69), (56, 69), (71, 58)):
        g.fill(px - 1, Y_PIT, pz - 1, px + 1, 74, pz + 1, PACKED_ICE)
        g.fill(px, Y_PIT, pz, px, 78, pz, Q_PILLAR)
        g.set(px - 1, 72, pz - 1, BLUE_ICE)
        g.set(px + 1, 72, pz + 1, BLUE_ICE)
        g.set(px, 73, pz - 1, SEA_LIGHT)
        g.set(px, 73, pz + 1, SEA_LIGHT)

    # =========================================================================
    # 3. SEGMENTED CHICANE BLUE-ICE MAGLEV DRILLING DRIFTS (NET HEIGHT 5, GUARDRAILS & JUMP GAPS!)
    # =========================================================================
    # North Segmented Chicane Drift (automatically mirrored to South Drift via _carve_sym_drift!):
    #   Seg N-A (West-North): X=29..46, Z=34..38 -> jogs North to Seg N-B: X=43..60, Z=25..29
    #   -> jogs South to Seg N-C: X=57..74, Z=30..34 -> jogs North to Seg N-D: X=71..90, Z=24..28
    #   -> bends South to Seg N-E: X=86..98, Z=28..38!
    _carve_sym_drift(g, 29, 34, 46, 39, Y_MAIN, height=5, ice_axis="x")
    _carve_sym_drift(g, 42, 25, 46, 35, Y_MAIN, height=5, ice_axis="z")
    _carve_sym_drift(g, 42, 25, 60, 29, Y_MAIN, height=5, ice_axis="x")
    _carve_sym_drift(g, 57, 25, 61, 34, Y_MAIN, height=5, ice_axis="z")
    _carve_sym_drift(g, 57, 30, 74, 34, Y_MAIN, height=5, ice_axis="x")
    _carve_sym_drift(g, 71, 24, 75, 34, Y_MAIN, height=5, ice_axis="z")
    _carve_sym_drift(g, 71, 24, 90, 28, Y_MAIN, height=5, ice_axis="x")
    _carve_sym_drift(g, 86, 24, 90, 39, Y_MAIN, height=5, ice_axis="z")
    _carve_sym_drift(g, 86, 34, 98, 39, Y_MAIN, height=5, ice_axis="x")

    # Guardrails along Blue-Ice bends with deliberate 2-block mid-track lane-switch jump openings!
    for gx1, gz, gx2 in ((34, 34, 38), (48, 29, 53), (77, 28, 82)):
        for rx1, rz, rx2 in ((gx1, gz, gx2), (*sym_xz(gx2, gz), sym_xz(gx1, gz)[0])):
            pass
    # Place crisp iron-bar / quartz-wall guardrails at chicane corners (leaving lane-switch jump gaps open)
    for bx, bz in ((41, 34), (47, 30), (56, 29), (62, 30), (70, 29), (76, 28), (85, 28)):
        for px, pz in ((bx, bz), sym_xz(bx, bz)):
            g.set(px, Y_MAIN + 1, pz, BARS)

    # =========================================================================
    # 4. INTERWOVEN CROSS-CUT DRIFTS, OBSERVATION WINDOWS & HIGH-LOW COVER
    # =========================================================================
    # Cross-drifts weaving North/South Drifts into the Central Polar Drill Cavity (with dogleg bends!)
    #   1. West-North Cross-Drift: (37..41, 39..48) -> jogs East (39..49, 45..49) -> enters Cavity NW (49..53, 49..54)
    _carve_sym_drift(g, 37, 39, 41, 48, Y_MAIN, height=5, ice_axis="z")
    _carve_sym_drift(g, 39, 45, 52, 49, Y_MAIN, height=5, ice_axis="x")
    _carve_sym_drift(g, 49, 48, 53, 52, Y_MAIN, height=5, ice_axis="z")

    #   2. Mid-North Monster-Tide Intake & Cross-Drift: Portal Alcove (60..66, 18..24) -> (61..65, 24..30)
    #      -> doglegs via (64..68, 34..44) -> enters Cavity North (62..66, 42..51)!
    _carve_sym_drift(g, 60, 18, 66, 24, Y_MAIN, height=5, ice_axis="z")
    _carve_sym_drift(g, 61, 24, 65, 34, Y_MAIN, height=5, ice_axis="z")
    _carve_sym_drift(g, 66, 30, 70, 44, Y_MAIN, height=5, ice_axis="z")
    _carve_sym_drift(g, 61, 42, 66, 52, Y_MAIN, height=5, ice_axis="z")

    #   3. East-North Cross-Drift: (82..86, 39..49) -> jogs West (74..84, 46..50) -> enters Cavity NE (74..78, 49..53)
    _carve_sym_drift(g, 82, 39, 86, 49, Y_MAIN, height=5, ice_axis="z")
    _carve_sym_drift(g, 74, 46, 84, 50, Y_MAIN, height=5, ice_axis="x")
    _carve_sym_drift(g, 74, 49, 78, 52, Y_MAIN, height=5, ice_axis="z")

    #   4. West/East Mid-Axis Cross-Connectors (linking Fast-Out Shock Pad & Return Vestibules into Central Cavity!)
    _carve_sym_drift(g, 36, 56, 49, 61, Y_MAIN, height=5, ice_axis="x")
    _carve_sym_drift(g, 34, 46, 38, 57, Y_MAIN, height=5, ice_axis="z")

    # Observation Windows (`cyan_stained_glass` & `iron_bars`) piercing partition walls between interwoven lanes!
    obs_windows = [
        (49, 41, 56, 41, GLASS_CYAN),  # Window between Seg N-C and West-North cross-drift
        (69, 39, 70, 44, BARS),        # Iron-bar recon grill along Mid-North drift
        (53, 50, 60, 50, GLASS_CYAN),  # Observation window looking from North Cross-Drift into Central Drill Cavity!
        (67, 50, 73, 50, GLASS_CYAN),  # Observation window NE into Central Drill Cavity!
    ]
    for wx1, wz1, wx2, wz2, wblk in obs_windows:
        g.fill(wx1, Y_MAIN + 2, wz1, wx2, Y_MAIN + 3, wz2, wblk)
        sx1, sz1 = sym_xz(wx2, wz2)
        sx2, sz2 = sym_xz(wx1, wz1)
        g.fill(sx1, Y_MAIN + 2, sz1, sx2, Y_MAIN + 3, sz2, wblk)

    # Staggered Cryo-Equipment Cover Pods & Rim Chicane Pillars inside Tunnels & Cavity Rim
    cover_pods = [
        (44, 58), (50, 58), (59, 53), (68, 53), (45, 27), (66, 32), (80, 26), (88, 36),
    ]
    for cx_p, cz_p in cover_pods:
        for px, pz in ((cx_p, cz_p), sym_xz(cx_p, cz_p)):
            g.set(px, Y_MAIN + 1, pz, IRON)
            g.set(px, Y_MAIN + 2, pz, Q_SLAB_BOT)
    # Cavity rim shelf & drift baffles to prevent 30+ block perimeter sniper lines
    for bx1, bz1, bx2, bz2 in ((49, 61, 51, 62), (61, 51, 62, 53), (49, 69, 51, 70), (69, 51, 70, 53), (34, 34, 35, 36), (76, 47, 77, 49)):
        for ax1, az1, ax2, az2 in ((bx1, bz1, bx2, bz2), (*sym_xz(bx2, bz2), *sym_xz(bx1, bz1))):
            g.fill(ax1, Y_MAIN + 1, az1, ax2, Y_MAIN + 3, az2, Q_BRICK)

    # =========================================================================
    # 5. UPPER CONDENSER OVERPASS GALLERIES & GATE SNIPER BALCONIES (Y_UP = 75, NET HEIGHT 4..5!)
    # =========================================================================
    # Climbs from Cavity Rim / Cross-Drift (Y_MAIN=70 -> Y_UP=75, 5 steps!) onto Upper Condenser Overpasses
    # North-West Overpass Stair: climbs West along Z=42..44 from X=57 -> X=52 (Y=70 -> Y=75)
    _carve_sym_drift(g, 56, 41, 61, 45, Y_MAIN, height=5)
    _carve_polar_stair_x(g, 42, 44, 56, -1, Y_MAIN, 5, headroom=4)
    _carve_polar_stair_x(g, 83, 85, 71, 1, Y_MAIN, 5, headroom=4)

    # Upper Condenser Gallery weaving over the North-West & South-East rims + Gate W1/W2/E1/E2 Sniper Ports!
    _carve_sym_drift(g, 42, 41, 51, 45, Y_UP, height=4, floor_blk=QUARTZ, ceil_blk=QUARTZ)
    _carve_sym_drift(g, 46, 45, 50, 54, Y_UP, height=4, floor_blk=QUARTZ, ceil_blk=QUARTZ)  # Overlooks Central Cavity!
    # Open balcony sightline from (47..49, Y_UP=75, Z=52..54) into Central Drill Cavity (ceiling Y=79 -> net height 4!)
    g.fill(47, Y_UP + 1, 51, 50, 78, 54, AIR)
    g.fill(47, Y_UP + 1, 54, 50, Y_UP + 1, 54, BARS)
    g.fill(77, Y_UP + 1, 73, 80, 78, 76, AIR)
    g.fill(77, Y_UP + 1, 73, 80, Y_UP + 1, 73, BARS)

    # Extend Upper Gallery West to Gate W1 Sniper Balcony (29..42, 35..39, Y_UP=75) & South-West to Gate W2 Sniper Balcony!
    _carve_sym_drift(g, 38, 35, 44, 43, Y_UP, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 29, 35, 38, 39, Y_UP, height=4, floor_blk=QUARTZ)
    # Cross-overpass along X=31..34 from Z=39 -> Z=89 (with dogleg chicane at Z=58..69 over Fast-Out!) to reach Gate W2 Sniper Port!
    _carve_sym_drift(g, 31, 39, 34, 56, Y_UP, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 31, 53, 37, 56, Y_UP, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 34, 56, 37, 72, Y_UP, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 31, 70, 37, 73, Y_UP, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 31, 73, 34, 92, Y_UP, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 29, 88, 34, 92, Y_UP, height=4, floor_blk=QUARTZ)

    # =========================================================================
    # 6. ELEVATED WEST & EAST BASES (Y_BASE = 75) + FAST-OUT BLUE-ICE MAGLEV LAUNCH
    # =========================================================================
    nb = Prefabs.build_faction_base(
        g, "north", 4, Y_BASE, 55, 20, 72,
        exit_facing="east",
        wall_block=POL_DS,
        rib_block=Q_BRICK,
        floor_block=QUARTZ,
        ceiling_light=SEA_LIGHT,
    )
    eb = Prefabs.build_faction_base(
        g, "east", 107, Y_BASE, 55, 123, 72,
        exit_facing="west",
        wall_block=POL_DS,
        rib_block=Q_BRICK,
        floor_block=QUARTZ,
        ceiling_light=PEARL_LIGHT,
    )

    # --- FAST-OUT SEGMENTED BLUE-ICE MAGLEV LAUNCH CHUTE (Y_BASE=75 -> 5-block drop to Y_MAIN=70!) ---
    # West Cyan Fast-Out: exits West Base East door (X=20, Z=62..64, Y=75) -> bends slightly (20..29, 61..65) -> (27..39, 63..67)
    # -> drops 5 blocks onto Shock Landing Pad (40..45, 62..67, Y_MAIN=70) right outside Central Drill Cavity!
    # Wait: keep Y_UP cross-overpass at X=34..37 separate! Notice Y_UP cross-overpass used X=34..37 at Y=75!
    # So run Fast-Out Launch Chute at Y_BASE-2 = 73 (step down 2 steps X=21->23 from Y=75 to Y=72, passing cleanly UNDER the Y=75 overpass?
    # Even simpler & cleaner: move Y_UP cross-overpass to X=43..46 over the mid-drift, keeping X=20..39 100% clear for the Y=75 Blue-Ice Launch Chute!).
    # Let's seal X=31..37, Z=53..73 at Y_UP and route the North-South upper connector via Cavity West Balcony (X=45..48, Z=41..86)!
    g.fill(30, Y_UP, 52, 38, 81, 74, POL_DS)
    g.fill(89, Y_UP, 53, 97, 81, 75, POL_DS)
    # Connect Gate W2 Sniper Balcony (29..34, 88..92, Y_UP=75) via (31..34, 76..89) -> (31..46, 76..79) -> stair down to South Drift!
    _carve_sym_drift(g, 31, 76, 34, 89, Y_UP, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 31, 76, 46, 79, Y_UP, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 43, 76, 47, 83, Y_UP, height=4, floor_blk=QUARTZ)
    # Symmetric 5-step climb from South Drift (X=43..46, Z=88, Y_MAIN=70) North to Z=83 (Y_UP=75)!
    _carve_sym_drift(g, 42, 88, 47, 92, Y_MAIN, height=5)
    _carve_polar_stair_z(g, 43, 46, 88, -1, Y_MAIN, 5, headroom=4)
    _carve_polar_stair_z(g, 81, 84, 39, 1, Y_MAIN, 5, headroom=4)

    # Now carve the clean Segmented Chicane Blue-Ice Launch Track from Base East wall (X=20, Z=62..64, Y=75) -> Drop Pad (39..44, 56..61, Y=70)!
    _carve_sym_drift(g, 20, 61, 31, 65, Y_BASE, height=4, floor_blk=QUARTZ, ice_axis="x")
    _carve_sym_drift(g, 28, 57, 31, 65, Y_BASE, height=4, floor_blk=QUARTZ, ice_axis="z")
    _carve_sym_drift(g, 28, 57, 39, 60, Y_BASE, height=4, floor_blk=QUARTZ, ice_axis="x")
    g.fill(20, Y_BASE + 1, 62, 21, Y_BASE + 3, 64, AIR)
    g.fill(106, Y_BASE + 1, 63, 107, Y_BASE + 3, 65, AIR)

    # Fast-Out Drop Shock Pad at (39..44, 56..61, floor Y_MAIN=70, ceiling Y=80 -> total height 9 <= 12!)
    for (lx1, lz1, lx2, lz2), (ch_x1, ch_z1, ch_x2, ch_z2) in (
        ((39, 56, 44, 61), (38, 57, 40, 60)),
        ((*sym_xz(44, 61), *sym_xz(39, 56)), (*sym_xz(40, 60), *sym_xz(38, 57))),
    ):
        g.fill(lx1, Y_MAIN, lz1, lx2, Y_MAIN, lz2, BLUE_ICE)
        g.fill(lx1, Y_MAIN + 1, lz1, lx2, 79, lz2, AIR)
        g.fill(lx1, 80, lz1, lx2, 80, lz2, QUARTZ)
        g.set((lx1 + lx2) // 2, 80, (lz1 + lz2) // 2, SEA_LIGHT)
        g.fill(ch_x1, Y_BASE + 1, ch_z1, ch_x2, 79, ch_z2, AIR)

    # =========================================================================
    # 7. SLOW-BACK U-SWITCHBACK RETURN RAMPS & 4 INTERLOCKED EM GATES (W1<->W2, E1<->E2)
    # =========================================================================
    # --- West-North Throat (Gate W1 / g0 at X=28, Z=35..38) & Sym East-South Throat (Gate E1 / g2 at X=99, Z=89..92) ---
    _carve_sym_drift(g, 19, 34, 30, 39, Y_MAIN, height=5)
    # U-turn North to Z=24..28 -> climb 5 steps West X=19->14 (Y=70->75) -> blind chicane South into Base North wall!
    _carve_sym_drift(g, 19, 24, 23, 35, Y_MAIN, height=5)
    _carve_polar_stair_x(g, 25, 28, 19, -1, Y_MAIN, 5, headroom=4)
    _carve_polar_stair_x(g, 99, 102, 108, 1, Y_MAIN, 5, headroom=4)
    _carve_sym_drift(g, 9, 25, 14, 42, Y_BASE, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 9, 39, 19, 42, Y_BASE, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 16, 42, 19, 55, Y_BASE, height=4, floor_blk=QUARTZ)
    g.fill(16, Y_BASE + 1, 54, 18, Y_BASE + 3, 56, AIR)
    g.fill(109, Y_BASE + 1, 71, 111, Y_BASE + 3, 73, AIR)

    # --- West-South Throat (Gate W2 / g1 at X=28, Z=89..92) & Sym East-North Throat (Gate E2 / g3 at X=99, Z=35..38) ---
    # Note: W2 is at (X=28, Z=89..92), whose 180-deg point mirror is E2 at (X=99, Z=35..38)!
    _carve_sym_drift(g, 19, 88, 30, 93, Y_MAIN, height=5)
    _carve_sym_drift(g, 19, 92, 23, 103, Y_MAIN, height=5)
    _carve_polar_stair_x(g, 99, 102, 19, -1, Y_MAIN, 5, headroom=4)
    _carve_polar_stair_x(g, 25, 28, 108, 1, Y_MAIN, 5, headroom=4)
    _carve_sym_drift(g, 9, 85, 14, 102, Y_BASE, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 6, 85, 14, 88, Y_BASE, height=4, floor_blk=QUARTZ)
    _carve_sym_drift(g, 6, 72, 9, 85, Y_BASE, height=4, floor_blk=QUARTZ)
    g.fill(6, Y_BASE + 1, 71, 8, Y_BASE + 3, 73, AIR)
    g.fill(119, Y_BASE + 1, 54, 121, Y_BASE + 3, 56, AIR)

    # Cavity rim shelf & drift baffles to prevent 30+ block perimeter sniper lines (placed AFTER return throats so never overwritten!)
    for bx1, bz1, bx2, bz2 in ((49, 61, 51, 62), (61, 51, 62, 53), (49, 69, 51, 70), (69, 51, 70, 53), (34, 34, 35, 36), (76, 47, 77, 49)):
        for ax1, az1, ax2, az2 in ((bx1, bz1, bx2, bz2), (*sym_xz(bx2, bz2), *sym_xz(bx1, bz1))):
            g.fill(ax1, Y_MAIN + 1, az1, ax2, Y_MAIN + 3, az2, Q_BRICK)

    # Solid EM Gate Bulkhead Frames + Upper Y_UP=75 Shooting Embrasures overlooking all 4 Gates!
    for gx, gz1, gz2, sx1, sx2, rail_x in (
        (28, 35, 38, 29, 31, 30),
        (28, 89, 92, 29, 31, 30),
        (99, 89, 92, 96, 98, 97),
        (99, 35, 38, 96, 98, 97),
    ):
        g.fill(gx, Y_MAIN + 1, gz1 - 1, gx, Y_MAIN + 5, gz2 + 1, IRON)
        g.fill(gx, Y_MAIN + 1, gz1, gx, Y_MAIN + 4, gz2, AIR)
        # Open shooting & observation port from Upper Sniper Balcony (Y_UP=75) down onto the gate & lodestone!
        g.fill(sx1, Y_MAIN + 4, gz1, sx2, Y_UP + 2, gz2, AIR)
        g.fill(rail_x, Y_UP + 1, gz1, rail_x, Y_UP + 1, gz2, Q_WALL)

    # Install 4 Interlocked Electromagnetic Bridge Gates (W1 <-> W2, E1 <-> E2; initial mask = 5)
    gate_w1 = Prefabs.install_gate_portal(
        g, "g0", "W1", "north", 0,
        AABB(28, Y_MAIN + 1, 35, 28, Y_MAIN + 4, 38),
        [
            ("in",  (29, Y_MAIN + 2, 34), (29, Y_MAIN + 3, 34), (30.2, Y_MAIN + 3.1, 34.5)),
            ("out", (27, Y_MAIN + 2, 39), (27, Y_MAIN + 3, 39), (26.1, Y_MAIN + 3.1, 39.5)),
            ("sky", (29, Y_UP + 1, 38),   (29, Y_UP + 2, 38),   (30.3, Y_UP + 2.3, 38.5)),
        ],
        initial_open=True,
        interlock_peer="g1",
    )
    gate_w2 = Prefabs.install_gate_portal(
        g, "g1", "W2", "north", 1,
        AABB(28, Y_MAIN + 1, 89, 28, Y_MAIN + 4, 92),
        [
            ("in",  (29, Y_MAIN + 2, 93), (29, Y_MAIN + 3, 93), (30.2, Y_MAIN + 3.1, 93.5)),
            ("out", (27, Y_MAIN + 2, 88), (27, Y_MAIN + 3, 88), (26.1, Y_MAIN + 3.1, 88.5)),
            ("sky", (29, Y_UP + 1, 89),   (29, Y_UP + 2, 89),   (30.3, Y_UP + 2.3, 89.5)),
        ],
        initial_open=False,
        interlock_peer="g0",
    )
    gate_e1 = Prefabs.install_gate_portal(
        g, "g2", "E1", "east", 2,
        AABB(99, Y_MAIN + 1, 89, 99, Y_MAIN + 4, 92),
        [
            ("in",  (98, Y_MAIN + 2, 93),  (98, Y_MAIN + 3, 93),  (97.0, Y_MAIN + 3.1, 93.5)),
            ("out", (100, Y_MAIN + 2, 88), (100, Y_MAIN + 3, 88), (101.2, Y_MAIN + 3.1, 88.5)),
            ("sky", (98, Y_UP + 1, 89),    (98, Y_UP + 2, 89),    (97.0, Y_UP + 2.3, 89.5)),
        ],
        initial_open=True,
        interlock_peer="g3",
    )
    gate_e2 = Prefabs.install_gate_portal(
        g, "g3", "E2", "east", 3,
        AABB(99, Y_MAIN + 1, 35, 99, Y_MAIN + 4, 38),
        [
            ("in",  (98, Y_MAIN + 2, 34),  (98, Y_MAIN + 3, 34),  (97.0, Y_MAIN + 3.1, 34.5)),
            ("out", (100, Y_MAIN + 2, 39), (100, Y_MAIN + 3, 39), (101.2, Y_MAIN + 3.1, 39.5)),
            ("sky", (98, Y_UP + 1, 38),    (98, Y_UP + 2, 38),    (97.0, Y_UP + 2.3, 38.5)),
        ],
        initial_open=False,
        interlock_peer="g2",
    )

    # =========================================================================
    # 8. MONSTER TIDE PORTALS (NORTH <-> SOUTH PERPENDICULAR POLAR SURGE)
    # =========================================================================
    for px, pz in ((63, 20), (64, 107)):
        g.fill(px - 2, Y_MAIN, pz - 1, px + 2, Y_MAIN, pz + 1, "minecraft:red_concrete")
        g.set(px, Y_MAIN, pz, SEA_LIGHT)

    tide = TideSpec(
        portal_0=PortalSpec(spawn_pos=(63, Y_MAIN + 1, 20), exit_pos=(64, Y_MAIN + 1, 107)),
        portal_1=PortalSpec(spawn_pos=(64, Y_MAIN + 1, 107), exit_pos=(63, Y_MAIN + 1, 20)),
    )

    # =========================================================================
    # 9. 3D EMBEDDED FROZEN ROCK & QUARTZ CONDENSER CRYSTAL ORE VEINS (>= 4..5 SOLID FACES!)
    # =========================================================================
    ores: list[OreNodeSpec] = []

    # A. 16 Rich Ores embedded into:
    #    - Central Superconducting Cryo-Drill Column ice-crystal buttresses
    #    - 4 Glacial Quartz-Ice Crystal Cluster Outcrops
    #    - Frozen Perimeter Rock Walls of the Central Drill Cavity
    rich_half_specs = [
        # 2 Central Cryo-Drill Crystal Buttress Veins (+ 2 sym = 4)
        (61, Y_PIT + 2, 63, (-1, 0, 0), PACKED_ICE, BLUE_ICE),
        (63, Y_PIT + 2, 61, (0, 0, -1), PACKED_ICE, Q_BRICK),
        # 4 Glacial Crystal Outcrop Veins (+ 4 sym = 8)
        (56, Y_PIT + 2, 59, (0, 0, 1),  PACKED_ICE, BLUE_ICE),
        (57, Y_PIT + 1, 58, (1, 0, 0),  PACKED_ICE, Q_BRICK),
        (56, Y_PIT + 2, 68, (0, 0, -1), PACKED_ICE, BLUE_ICE),
        (57, Y_PIT + 1, 69, (1, 0, 0),  PACKED_ICE, Q_BRICK),
        # 2 Recessed Frozen Cavity Rim Wall Veins at Y_MAIN+2 (+ 2 sym = 4) -> Total 16 Rich Ores!
        (48, Y_MAIN + 2, 63, (1, 0, 0), PACKED_ICE, DEEPSLATE),
        (55, Y_MAIN + 2, 50, (0, 0, 1), Q_BRICK, BLUE_ICE),
    ]
    for ox, oy, oz, (edx, edy, edz), h_blk, a_blk in rich_half_specs:
        Prefabs.embed_ore_pocket(g, ox, oy, oz, (edx, edy, edz), "minecraft:deepslate_emerald_ore", h_blk, a_blk)
        ores.append(OreNodeSpec("rich", (ox, oy, oz)))
        sox, soz = sym_xz(ox, oz)
        Prefabs.embed_ore_pocket(g, sox, oy, soz, (-edx, edy, -edz), "minecraft:deepslate_emerald_ore", h_blk, a_blk)
        ores.append(OreNodeSpec("rich", (sox, oy, soz)))

    # B. 16 Side Ores embedded into frost-vein wall pockets along Chicane Drilling Drifts & Upper Condenser Galleries:
    side_half_specs = [
        # 5 Chicane Drilling Drift Frost-Wall Veins (+ 5 sym = 10)
        (36, Y_MAIN + 2, 33, (0, 0, 1),  Q_BRICK, PACKED_ICE),
        (51, Y_MAIN + 2, 24, (0, 0, 1),  Q_BRICK, BLUE_ICE),
        (68, Y_MAIN + 1, 35, (0, 0, -1), POL_DS, PACKED_ICE),
        (80, Y_MAIN + 2, 23, (0, 0, 1),  Q_BRICK, BLUE_ICE),
        (93, Y_MAIN + 2, 33, (0, 0, 1),  Q_BRICK, PACKED_ICE),
        # 3 Upper Y_UP=75 Condenser Gallery Crystal Niches (+ 3 sym = 6) -> Total 16 Side Ores!
        (45, Y_UP + 2, 40, (0, 0, 1),    Q_BRICK, BLUE_ICE),
        (34, Y_UP + 2, 34, (0, 0, 1),    Q_BRICK, PACKED_ICE),
        (38, Y_UP + 2, 75, (0, 0, 1),    Q_BRICK, BLUE_ICE),
    ]
    for ox, oy, oz, (edx, edy, edz), h_blk, a_blk in side_half_specs:
        Prefabs.embed_ore_pocket(g, ox, oy, oz, (edx, edy, edz), "minecraft:deepslate_iron_ore", h_blk, a_blk)
        ores.append(OreNodeSpec("side", (ox, oy, oz)))
        sox, soz = sym_xz(ox, oz)
        Prefabs.embed_ore_pocket(g, sox, oy, soz, (-edx, edy, -edz), "minecraft:deepslate_iron_ore", h_blk, a_blk)
        ores.append(OreNodeSpec("side", (sox, oy, soz)))

    # =========================================================================
    # 10. MIDGROUND MECHANISM: SUPERCONDUCTING MAGLEV PULSE & LIQUID NITROGEN MIST
    # =========================================================================
    maglev_boost_cmds = [
        'execute in minecraft:overworld as @a[tag=mtg.play,gamemode=!spectator,x=0,y=62,z=12,dx=127,dy=23,dz=103] at @s if block ~ ~-1 ~ minecraft:blue_ice run effect give @s minecraft:speed 2 1 true',
        'execute in minecraft:overworld as @a[tag=mtg.play,gamemode=!spectator,x=0,y=62,z=12,dx=127,dy=23,dz=103] at @s if block ~ ~-1 ~ minecraft:blue_ice run particle minecraft:electric_spark ~ ~0.2 ~ 0.3 0.1 0.3 0.02 6 force',
    ]

    cryo_mist_pulse_cmds = [
        'execute in minecraft:overworld run particle minecraft:snowflake 64.0 70.0 64.0 10 1.4 8 0.04 130 force',
        'execute in minecraft:overworld run particle minecraft:cloud 64.0 69.5 64.0 9 0.8 7 0.02 55 force',
        'execute in minecraft:overworld positioned 64.0 70 64.0 run playsound minecraft:block.powder_snow.step ambient @a[distance=..50] ~ ~ ~ 1.0 0.7',
        # Tactical Cryo-Mist pressure ONLY inside the lower Central Drill Basin (X=53..74, Y=68..71, Z=55..72)
        'execute in minecraft:overworld as @a[tag=mtg.play,gamemode=!spectator,x=53,y=68,z=55,dx=21,dy=3,dz=17] run effect give @s minecraft:slowness 2 1 true',
        'execute in minecraft:overworld as @a[tag=mtg.play,gamemode=!spectator,x=53,y=68,z=55,dx=21,dy=3,dz=17] run effect give @s minecraft:mining_fatigue 2 0 true',
        'execute in minecraft:overworld run title @a[tag=mtg.play,gamemode=!spectator,x=53,y=68,z=55,dx=21,dy=3,dz=17] actionbar {"text":"❄ 钻探井寒雾弥漫！速登外环台地或弯折蓝冰滑轨！","color":"aqua","bold":true}',
    ]

    cryo_surge_cmds = [
        'execute in minecraft:overworld positioned 64.0 72 64.0 run playsound minecraft:block.amethyst_cluster.chime ambient @a[distance=..80] ~ ~ ~ 0.9 1.2',
        'execute in minecraft:overworld run particle minecraft:end_rod 64.0 72.0 64.0 14 1.8 11 0.04 95 force',
        'tellraw @a[tag=mtg.play] {"text":"[超导磁浮所] 极地寒雾消散！石英冷凝晶簇富矿脉重新凝结！","color":"aqua"}',
    ]
    for i in range(1, 17):
        cryo_surge_cmds.append(
            f"execute if score #rich{i} mt.ore matches 0.. store result score #rich{i} mt.ore run function mtgame:ore/choose/rich"
        )

    midground_hook = MidgroundHookSpec(
        name="cryolab_maglev_cryomist",
        description="弯折蓝冰滑轨持续赋予 Speed II 机动 + 每40秒中央极地钻探井泄放7秒低温寒雾并催熟晶簇富矿脉",
        load_cmds=[
            "scoreboard objectives add mt.cryo dummy",
            "scoreboard players set #cycle mt.cryo 180",
            "scoreboard players set #ten mt.cryo 10",
            "scoreboard players set #twenty mt.cryo 20",
        ],
        reset_cmds=[
            "scoreboard objectives add mt.cryo dummy",
            "scoreboard players set #cycle mt.cryo 180",
            "scoreboard players set #ten mt.cryo 10",
            "scoreboard players set #twenty mt.cryo 20",
        ],
        tick_cmds=[
            "execute unless score #phase mtg.match matches 1 run return 0",
            "scoreboard players add #cycle mt.cryo 1",
            "execute if score #cycle mt.cryo matches 800.. run scoreboard players set #cycle mt.cryo 0",
            "scoreboard players operation #m10 mt.cryo = #cycle mt.cryo",
            "scoreboard players operation #m10 mt.cryo %= #ten mt.cryo",
            "execute if score #m10 mt.cryo matches 0 run function mtgame:maps/cryolab/hazard/maglev_boost",
            'execute if score #cycle mt.cryo matches 680 run tellraw @a[tag=mtg.play] {"text":"[极地钻探警报] 冷凝阀即将泄压！6秒后中央钻探井将弥漫低温寒雾！","color":"aqua"}',
            'execute if score #cycle mt.cryo matches 680 in minecraft:overworld positioned 64.0 72 64.0 run playsound minecraft:block.beacon.ambient ambient @a[distance=..80] ~ ~ ~ 0.9 1.4',
            'execute if score #cycle mt.cryo matches 0 run tellraw @a[tag=mtg.play] {"text":"[液氮寒潮] 钻探井寒雾弥漫！借助弯折蓝冰滑轨或外环巷道转移！","color":"blue","bold":true}',
            "execute if score #cycle mt.cryo matches 0..139 run scoreboard players operation #m20 mt.cryo = #cycle mt.cryo",
            "execute if score #cycle mt.cryo matches 0..139 run scoreboard players operation #m20 mt.cryo %= #twenty mt.cryo",
            "execute if score #cycle mt.cryo matches 0..139 if score #m20 mt.cryo matches 0 run function mtgame:maps/cryolab/hazard/cryo_mist_pulse",
            "execute if score #cycle mt.cryo matches 140 run function mtgame:maps/cryolab/hazard/cryo_surge",
        ],
        extra_functions={
            "maglev_boost": maglev_boost_cmds,
            "cryo_mist_pulse": cryo_mist_pulse_cmds,
            "cryo_surge": cryo_surge_cmds,
        },
    )

    spec = MapSpec(
        map_id=5,
        slug="cryolab",
        display_name="超导磁浮所",
        subtitle="紧凑极地钻探矿站 · 弯折蓝冰滑轨/冰封石英晶簇矿脉/三线观察窗巷道",
        bounds=bounds,
        north_base=nb,
        east_base=eb,
        ore_nodes=ores,
        gates=[gate_w1, gate_w2, gate_e1, gate_e2],
        tide=tide,
        midground_hook=midground_hook,
    )
    return g, spec


def main() -> None:
    print("[Map 4: cryolab] Building compact underground polar drilling & maglev station for 超导磁浮所...")
    grid, spec = build_cryolab_arena()
    print("[Map 4: cryolab] Compiling, validating strict architectural/ore redlines, and baking flow-field...")
    res = compile_and_install_map(grid, spec)
    print("\n=== MAP 4 (cryolab / 超导磁浮所) REFACTORED & INSTALLED ===")
    for k, v in res.items():
        print(f"  {k}: {v}")


if __name__ == "__main__":
    main()
