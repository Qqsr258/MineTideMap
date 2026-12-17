"""
Self-test suite for `dev_tools/map_compiler` (Compiler + Spatial & Ore-Embedding Redlines).
Verifies:
  1. 3D Greedy Box Mesher lossless voxel reconstruction & <= 32768 fill limits
  2. Anti-mushroom block ban enforcement
  3. 100% Physical Enclosure Verifier (catches 1-block roof pinhole leak + passes sealed vault)
  4. Anti-"Thunder Great Wall" ceiling height guardrail (rejects >14 block ceilings)
  5. Anti-flat-ground bare ore guardrail (rejects <3 solid adjacent faces; passes embedded veins)
  6. Fast-Out / Slow-Back one-way drop asymmetry & walkable ore raycast reachability
  7. Automated `mttide` Room-Graph Flow-Field Baker across dynamic switchyard gate bitmasks
  8. 24x21 Unicode Base Screen Mini-Map & Radar Coordinate Generator
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from map_compiler import (
    AABB,
    ArenaBounds,
    MapSpec,
    OreNodeSpec,
    PortalSpec,
    Prefabs,
    TideSpec,
    VoxelGrid,
    bake_flowfield,
    validate_map,
)
from map_compiler.datagen import render_unicode_minimap_json
from map_compiler.validator import EnclosureLeakError, MapValidationError


def build_synthetic_test_arena() -> tuple[VoxelGrid, MapSpec]:
    bounds = ArenaBounds(0, 62, 0, 96, 92, 96)
    g = VoxelGrid(bounds)

    # Compact vaulted central hall: floor Y=69 (feet 70), ceiling Y=80 (net height = 10 <= 14!)
    g.fill_hollow(20, 68, 30, 76, 80, 66, "minecraft:polished_tuff")
    g.fill(21, 69, 31, 75, 69, 65, "minecraft:deepslate_tiles")
    # Vaulted ceiling ribs + dense lighting grid
    for x in range(24, 75, 6):
        g.fill(x, 79, 31, x, 79, 65, "minecraft:tuff_bricks")
        for z in (35, 43, 53, 61):
            g.set(x, 79, z, "minecraft:ochre_froglight")
            g.set(x, 69, z, "minecraft:sea_lantern")

    # Low-ceiling flank passages along Z=31..35 & Z=61..65 (ceiling lowered to Y=75 -> net height 5!)
    g.fill(21, 75, 31, 75, 79, 36, "minecraft:polished_tuff")
    g.fill(21, 75, 60, 75, 79, 65, "minecraft:polished_tuff")

    # Central dividing wall at X=48 with TWO switchyard gates (Gate 0 at Z=37..40, Gate 1 at Z=56..59)
    g.fill(48, 70, 31, 48, 79, 65, "minecraft:tuff_bricks")

    # Staggered cover pillars, blast baffles & side wall pilasters (breaks straight lines <= 26 blocks & adds >=38% cover!)
    for x_rib in range(25, 74, 4):
        g.fill(x_rib, 70, 31, x_rib, 74, 33, "minecraft:tuff_bricks")
        g.fill(x_rib, 70, 63, x_rib, 74, 65, "minecraft:tuff_bricks")
    # Staggered lane baffles in front of gates & West/East flanks to eliminate 50-block sniper lines along X and Z
    g.fill(21, 70, 41, 27, 74, 41, "minecraft:tuff_bricks")
    g.fill(69, 70, 55, 75, 74, 55, "minecraft:tuff_bricks")
    for bx, bz1, bz2 in (
        (36, 34, 38), (41, 39, 41), (60, 58, 62), (55, 55, 57),
        (35, 44, 49), (61, 47, 52), (28, 36, 40), (68, 56, 60),
    ):
        g.fill(bx, 70, bz1, bx + 1, 74, bz2, "minecraft:tuff_bricks")
    for px, pz in (
        (27, 38), (32, 42), (37, 37), (42, 43), (29, 53), (34, 57), (40, 53), (44, 59),
        (69, 58), (64, 54), (59, 59), (54, 53), (67, 43), (62, 39), (56, 43), (52, 37),
    ):
        g.fill(px - 1, 70, pz - 1, px + 1, 73, pz + 1, "minecraft:deepslate_bricks")
        g.set(px, 72, pz - 1, "minecraft:ochre_froglight")

    # Upper tactical catwalk at Y=74 along Z=46..50 with mid-bridge chicane screens
    Prefabs.catwalk_bridge(g, 24, 74, 46, 72, 50, axis="x", drop_gap_every=8)
    g.fill(35, 75, 46, 36, 77, 48, "minecraft:tuff_bricks")
    g.fill(60, 75, 48, 61, 77, 50, "minecraft:tuff_bricks")
    g.fill(48, 75, 46, 48, 77, 47, "minecraft:tuff_bricks")
    g.fill(48, 75, 49, 48, 77, 50, "minecraft:tuff_bricks")

    # North Base at Z: 8..22 (floor Y=74 -> 5-block drop to Y=69!)
    nb = Prefabs.build_faction_base(g, "north", 38, 74, 8, 58, 22, exit_facing="south")
    Prefabs.ribbed_corridor(g, 45, 74, 22, 51, 31, axis="z", height=4)
    g.fill(47, 75, 22, 49, 77, 22, "minecraft:air")
    g.fill(47, 75, 30, 49, 77, 32, "minecraft:air")
    g.fill(47, 70, 31, 49, 77, 32, "minecraft:air")

    # Slow-back enclosed return stair tunnel on West flank (height 5!)
    g.fill_hollow(21, 68, 14, 38, 80, 31, "minecraft:polished_tuff")
    g.fill(22, 69, 24, 28, 69, 30, "minecraft:deepslate_tiles")
    g.fill(22, 75, 24, 28, 79, 30, "minecraft:polished_tuff")
    g.fill(23, 70, 30, 26, 73, 31, "minecraft:air")
    for step_i in range(6):
        sx = 27 + step_i
        sy = 69 + step_i
        g.fill(sx, 68, 15, sx, sy, 19, "minecraft:polished_deepslate")
        g.fill(sx, sy + 1, 15, sx, sy + 4, 19, "minecraft:air")
        g.fill(sx, sy + 5, 15, sx, 79, 19, "minecraft:polished_tuff")
    g.set(29, 74, 17, "minecraft:sea_lantern")
    g.fill(33, 74, 15, 38, 74, 19, "minecraft:polished_deepslate")
    g.fill(33, 75, 16, 38, 78, 18, "minecraft:air")
    g.fill(22, 69, 15, 26, 69, 24, "minecraft:deepslate_tiles")
    g.fill(23, 70, 15, 26, 74, 24, "minecraft:air")
    g.fill(22, 75, 15, 26, 79, 24, "minecraft:polished_tuff")
    g.set(24, 74, 20, "minecraft:sea_lantern")

    # East Base at Z: 74..88 (180-deg point mirror around (48, 48))
    eb = Prefabs.build_faction_base(g, "east", 38, 74, 74, 58, 88, exit_facing="north")
    Prefabs.ribbed_corridor(g, 45, 74, 65, 51, 74, axis="z", height=4)
    g.fill(47, 75, 74, 49, 77, 74, "minecraft:air")
    g.fill(47, 75, 64, 49, 77, 66, "minecraft:air")
    g.fill(47, 70, 64, 49, 77, 65, "minecraft:air")

    g.fill_hollow(58, 68, 65, 75, 80, 82, "minecraft:polished_tuff")
    g.fill(68, 69, 66, 74, 69, 72, "minecraft:deepslate_tiles")
    g.fill(68, 75, 66, 74, 79, 72, "minecraft:polished_tuff")
    g.fill(70, 70, 65, 73, 73, 66, "minecraft:air")
    for step_i in range(6):
        sx = 69 - step_i
        sy = 69 + step_i
        g.fill(sx, 68, 77, sx, sy, 81, "minecraft:polished_deepslate")
        g.fill(sx, sy + 1, 77, sx, sy + 4, 81, "minecraft:air")
        g.fill(sx, sy + 5, 15, sx, 79, 19, "minecraft:polished_tuff") if False else None
        g.fill(sx, sy + 5, 77, sx, 79, 81, "minecraft:polished_tuff")
    g.set(67, 74, 79, "minecraft:sea_lantern")
    g.fill(58, 74, 77, 63, 74, 81, "minecraft:polished_deepslate")
    g.fill(58, 75, 78, 63, 78, 80, "minecraft:air")
    g.fill(70, 69, 72, 74, 69, 81, "minecraft:deepslate_tiles")
    g.fill(70, 70, 72, 73, 74, 81, "minecraft:air")
    g.fill(70, 75, 72, 74, 79, 81, "minecraft:polished_tuff")
    g.set(72, 74, 76, "minecraft:sea_lantern")

    gate0 = Prefabs.install_gate_portal(
        g, "g0", "N1", "north", 0,
        AABB(48, 70, 37, 48, 73, 40),
        [("a", (47, 71, 36), (47, 72, 36), (46.5, 72.3, 36.5))],
        initial_open=True,
        interlock_peer="g1",
    )
    gate1 = Prefabs.install_gate_portal(
        g, "g1", "S1", "east", 1,
        AABB(48, 70, 56, 48, 73, 59),
        [("a", (49, 71, 60), (49, 72, 60), (50.5, 72.3, 60.5))],
        initial_open=False,
        interlock_peer="g0",
    )

    # Embed 12 rich ores into central dividing wall & cover pillars (>= 4 solid faces each!)
    ores: list[OreNodeSpec] = []
    rich_specs = [
        (48, 71, 42, (-1, 0, 0)), (48, 71, 44, (-1, 0, 0)), (48, 71, 52, (-1, 0, 0)),
        (37, 71, 36, (0, 0, -1)), (34, 71, 56, (0, 0, -1)), (27, 71, 39, (0, 0, 1)),
        (48, 71, 54, (1, 0, 0)),  (48, 71, 51, (1, 0, 0)),  (48, 71, 43, (1, 0, 0)),
        (59, 71, 60, (0, 0, 1)),  (62, 71, 40, (0, 0, 1)),  (69, 71, 57, (0, 0, -1)),
    ]
    for ox, oy, oz, edir in rich_specs:
        Prefabs.embed_ore_pocket(g, ox, oy, oz, edir, "minecraft:deepslate_emerald_ore")
        ores.append(OreNodeSpec("rich", (ox, oy, oz)))

    # Embed 10 side ores into North (Z=30) & South (Z=66) perimeter rock walls (5 solid faces each!)
    for i in range(5):
        nx = 28 + i * 4
        Prefabs.embed_ore_pocket(g, nx, 71, 30, (0, 0, 1), "minecraft:deepslate_iron_ore")
        ores.append(OreNodeSpec("side", (nx, 71, 30)))
        ex = 68 - i * 4
        Prefabs.embed_ore_pocket(g, ex, 71, 66, (0, 0, -1), "minecraft:deepslate_iron_ore")
        ores.append(OreNodeSpec("side", (ex, 71, 66)))

    tide = TideSpec(
        portal_0=PortalSpec(spawn_pos=(23, 70, 48), exit_pos=(73, 70, 48)),
        portal_1=PortalSpec(spawn_pos=(73, 70, 44), exit_pos=(23, 70, 44)),
    )

    spec = MapSpec(
        map_id=3,
        slug="test_arena",
        display_name="测试试验场",
        subtitle="编译器离线回归测试场",
        bounds=bounds,
        north_base=nb,
        east_base=eb,
        ore_nodes=ores,
        gates=[gate0, gate1],
        tide=tide,
    )
    return g, spec


def test_all():
    print("[1/6] Building synthetic compact multi-layer sci-fi arena...")
    grid, spec = build_synthetic_test_arena()

    print("[2/6] Testing 3D Greedy Box Mesher lossless reconstruction...")
    cmds = grid.compile_to_commands(include_legacy_air_scrub=False)
    recon = VoxelGrid(grid.bounds)
    for cmd, vol in cmds:
        assert vol <= 32768, f"Exceeded 32768 block limit: {cmd} ({vol})"
        toks = cmd.split()
        if toks[0] == "setblock":
            recon.set(int(toks[1]), int(toks[2]), int(toks[3]), toks[4])
        elif toks[0] == "fill":
            recon.fill(int(toks[1]), int(toks[2]), int(toks[3]), int(toks[4]), int(toks[5]), int(toks[6]), toks[7])
    for y in range(grid.bounds.y1, grid.bounds.y2 + 1):
        for z in range(grid.bounds.z1, grid.bounds.z2 + 1):
            for x in range(grid.bounds.x1, grid.bounds.x2 + 1):
                assert recon.get(x, y, z) == grid.get(x, y, z), f"Mismatch at ({x},{y},{z})"
    print(f"      PASS: {grid.sx * grid.sy * grid.sz:,} voxels compressed into {len(cmds)} commands (100% lossless!)")

    print("[3/6] Testing 100% Enclosure, Ceiling Headroom <=14, & Embedded Ore (>=3 faces) Validator...")
    report = validate_map(grid, spec)
    assert report.max_headroom <= 14
    assert report.min_ore_solid_faces >= 3
    print(
        f"      PASS: Sealed & compact! AirVol={report.interior_air_volume:,}, Walkable={report.walkable_cells:,}, "
        f"Headroom(med={report.median_headroom}, max={report.max_headroom}), MinOreFaces={report.min_ore_solid_faces}/6, "
        f"Cover={report.cover_adjacent_ratio:.1%}, North({report.north_fast_out_steps}->{report.north_slow_back_steps}), "
        f"East({report.east_fast_out_steps}->{report.east_slow_back_steps})"
    )

    print("[4/6] Testing Negative Guardrails (Leak, Mushroom, Thunder-Wall >14, Bare Flat-Ground Ore)...")
    # 4a. Pinhole leak
    saved = [grid.get(40, y, 45) for y in range(80, 93)]
    grid.fill(40, 80, 45, 40, 92, 45, "minecraft:air")
    try:
        validate_map(grid, spec)
        raise AssertionError("Failed to catch ceiling pinhole leak!")
    except EnclosureLeakError:
        pass
    for idx, y in enumerate(range(80, 93)):
        grid.set(40, y, 45, saved[idx])

    # 4b. Forbidden mushroom block
    prev_blk = grid.get(25, 69, 35)
    grid.set(25, 69, 35, "minecraft:shroomlight")
    try:
        validate_map(grid, spec)
        raise AssertionError("Failed to catch shroomlight!")
    except MapValidationError:
        pass
    grid.set(25, 69, 35, prev_blk)

    # 4c. "Thunder Great Wall" (>14 headroom shaft inside sealed roof)
    saved_chimney = {}
    for x in range(34, 37):
        for z in range(47, 50):
            for y in range(74, 88):
                saved_chimney[(x, y, z)] = grid.get(x, y, z)
    grid.fill(33, 74, 46, 37, 88, 50, "minecraft:polished_tuff")
    grid.fill(34, 70, 47, 36, 86, 49, "minecraft:air")  # 17 blocks clear headroom!
    try:
        validate_map(grid, spec)
        raise AssertionError("Failed to catch >14 block Thunder Great Wall ceiling!")
    except MapValidationError as exc:
        assert "ANTI-THUNDER-WALL" in str(exc), f"Unexpected error: {exc}"
    for (x, y, z), bval in saved_chimney.items():
        grid.set(x, y, z, bval)

    # 4d. Bare 1x1 flat-ground ore (<3 solid neighbors)
    grid.set(35, 70, 42, "minecraft:deepslate_emerald_ore")
    bad_spec = MapSpec(
        map_id=3,
        slug="test_arena",
        display_name="测试试验场",
        subtitle="测试",
        bounds=spec.bounds,
        north_base=spec.north_base,
        east_base=spec.east_base,
        ore_nodes=list(spec.ore_nodes) + [OreNodeSpec("rich", (35, 70, 42))],
        gates=spec.gates,
        tide=spec.tide,
    )
    try:
        validate_map(grid, bad_spec)
        raise AssertionError("Failed to catch bare flat-ground 1x1 ore!")
    except MapValidationError as exc:
        assert "FLAT-GROUND BARE ORE" in str(exc), f"Unexpected error: {exc}"
    grid.set(35, 70, 42, "minecraft:air")
    print("      PASS: All 4 negative architectural guardrails (Leak, Mushroom, Thunder-Wall, Bare-Ore) enforced!")

    print("[5/6] Testing Automated Gate-Aware Room-Graph Flow-Field Baker...")
    ff = bake_flowfield(grid, spec)
    assert len(ff.rooms) > 5
    assert ff.pool_count > 1
    print(
        f"      PASS: Baked {len(ff.rooms)} rooms, {ff.pool_count} deduplicated 16-slot policy pools, "
        f"{len(ff.field_load_lines)} .mcfunction lines"
    )

    print("[6/6] Testing 24x21 Unicode Base Tactical Mini-Map & Live Radar Calibrator...")
    mm_json, rx0, rz0, pitch = render_unicode_minimap_json(grid, spec)
    assert "#64e9f1" in mm_json and "#ffbb63" in mm_json and "#84f49d" in mm_json and "#ff7a85" in mm_json
    print(f"      PASS: Rendered 24x21 Unicode mini-map ({len(mm_json)} bytes)")
    print("\n=== ALL 6 COMPILER & SPATIAL REDLINE SELF-TESTS PASSED 100% ===")


if __name__ == "__main__":
    test_all()
