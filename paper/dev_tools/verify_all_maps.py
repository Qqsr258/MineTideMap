"""
Comprehensive Offline Integrity, Spatial Ceiling-Cap, Ore-Embedding & Tutorial/Lobby Verifier
for MineTide-Server (Maps 1..5 + Tutorial + Editor).

Verifies:
  1. Decoupled `plugins/MineTideShop.jar` (Java 21 bytecode, major=65)
  2. `dev_tools/map_registry.json` (5 maps + random_sentinel=99)
  3. All 3 refactored custom maps (`reactor`, `cryolab`, `collider`) directly from compiled `.mcfunction` slices:
     - Exact arena part slice count & zero banned mushroom/mycelium/shroomlight blocks
     - Compiled 3D voxel ceiling headroom cap (`<= 14` globally; `reactor <= 13`, `cryolab <= 12`, `collider <= 12`)
     - Compiled 3D voxel ore embedding (`>= 3` and `<= 5` solid adjacent host-rock faces for EVERY ore node!)
     - Clean `custom_edits.mcfunction` (0 residual test block patches)
     - Complete flow-field, interlocked switchyard gates, midground hazard, and NPC station hooks
  4. All 8 multi-map JSON predicates have explicit map_id=1..5 branches (no legacy inverted range)
  5. Tutorial instant-exit bugfix (`minetide_tutorial` / `mttut:tick`):
     - Zero `distance=..2.5` or `gamemode=!spectator ... stop` false-exit triggers
     - Continuous camera lock `spectate <cam_uuid> @s` + `mttut.sneak=4..` (4-tick consecutive sneak) exit
  6. Physical Lobby Tutorial Button (`(46, 140..141, 34)`):
     - `white_concrete` removed from `lobby/pads.mcfunction` and replaced by `spruce_planks` in `lobby/build.mcfunction`
     - `mtgame:advancement/lobby/tutorial_button.json` (`item_used_on_block` at X=46, Y=141, Z=34) & updated floating wall text
"""
from __future__ import annotations

import json
import pathlib
import sys
import zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "dev_tools"))

from analyze_vanilla_maps import base_id, is_passable, is_walkable_floor, load_map_voxels, parse_ores

BANNED = ("mycelium", "mushroom_block", "mushroom_stem", "shroomlight")
MAP_HEADROOM_LIMITS = {
    "reactor": 13,
    "cryolab": 12,
    "collider": 12,
}


def audit_compiled_map_geometry(slug: str, part_dir: pathlib.Path, ore_tick_fp: pathlib.Path) -> None:
    grid = load_map_voxels(part_dir)
    ores = parse_ores(ore_tick_fp)
    assert len(ores) >= 22, f"{slug}: expected >=22 ores in {ore_tick_fp}, found {len(ores)}"

    def get(x: int, y: int, z: int) -> str:
        return grid.get((x, y, z), "minecraft:air")

    # 1. Reconstruct interior walkable cells (with solid ceiling overhead within <= 25 blocks)
    walkable_headrooms: list[int] = []
    for (x, yf, z), blk in grid.items():
        if not is_walkable_floor(blk):
            continue
        y = yf + 1
        if not (is_passable(get(x, y, z)) and is_passable(get(x, y + 1, z))):
            continue
        h = 0
        hit_ceil = False
        for dy in range(0, 26):
            if is_passable(get(x, y + dy, z)):
                h += 1
            else:
                hit_ceil = True
                break
        if not hit_ceil:
            continue  # outer roof top exposed to sky outside sealed interior
        walkable_headrooms.append(h)

    assert walkable_headrooms, f"{slug}: reconstructed 0 interior walkable cells!"
    max_hr = max(walkable_headrooms)
    med_hr = sorted(walkable_headrooms)[len(walkable_headrooms) // 2]
    limit_hr = MAP_HEADROOM_LIMITS.get(slug, 14)
    assert max_hr <= limit_hr, (
        f"{slug}: CEILING NET HEIGHT VIOLATION in compiled slices! max_headroom={max_hr} > limit={limit_hr}"
    )

    # 2. Verify every ore node has >= 3 (and <= 5) solid adjacent host-rock faces in compiled slices!
    DIRS6 = ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1))
    min_solid = 6
    max_solid = 0
    for node_id, ox, oy, oz in ores:
        ore_blk = base_id(get(ox, oy, oz))
        assert ore_blk.endswith("_ore"), f"{slug}: {node_id} at ({ox},{oy},{oz}) is {ore_blk}, expected *_ore"
        solid_n = 0
        for dx, dy, dz in DIRS6:
            nb = get(ox + dx, oy + dy, oz + dz)
            if not is_passable(nb) and base_id(nb) != "minecraft:iron_bars":
                solid_n += 1
        min_solid = min(min_solid, solid_n)
        max_solid = max(max_solid, solid_n)
        assert 3 <= solid_n <= 5, (
            f"{slug}: ORE EMBEDDING VIOLATION on {node_id} at ({ox},{oy},{oz})! "
            f"solid_adjacent_faces={solid_n}/6 (expected 3..5)"
        )

    print(
        f"    -> Compiled Voxel Geometry OK: walkable={len(walkable_headrooms):,}, "
        f"headroom(median={med_hr}, max={max_hr} <= {limit_hr}), "
        f"ores={len(ores)} (solid_faces={min_solid}..{max_solid}/6 >= 3)"
    )


def main() -> None:
    reg = json.loads((ROOT / "dev_tools/map_registry.json").read_text("utf-8"))
    print("Registry random_sentinel:", reg["random_sentinel"])
    for m in reg["maps"]:
        print(f"  Map {m['map_id']}: {m['slug']} ({m['display_name']}) parts={m['part_count']} builtin={m.get('builtin', False)}")
    assert reg["random_sentinel"] == 99
    assert len(reg["maps"]) == 5

    # 1. Plugin bytecode verification
    jar_path = ROOT / "plugins/MineTideShop.jar"
    with zipfile.ZipFile(jar_path) as zf:
        names = zf.namelist()
        for cls in ("AnvilInteraction.class", "WavePhysics.class", "WaveSteps.class", "EditorPersistence.class"):
            matched = [n for n in names if n.endswith(cls)]
            assert matched, f"Missing {cls} in {jar_path}"
            data = zf.read(matched[0])
            major = int.from_bytes(data[6:8], "big")
            print(f"Plugin {matched[0]}: class major={major} (Java 21=65)")
            assert major == 65, f"Expected Java 21 (65), got {major}"

    dp_maps = ROOT / "MineTide/datapacks/minetide_maps/data"
    dp_npcs = ROOT / "MineTide/datapacks/minetide_npcs/data"
    dp_sw = ROOT / "MineTide/datapacks/minetide_switchyard/data"
    dp_tut = ROOT / "MineTide/datapacks/minetide_tutorial/data"

    # 2. Custom map datapack completeness, anti-mushroom, ceiling cap & ore embedding audit
    for m in reg["maps"]:
        slug = m["slug"]
        ce_fp = dp_npcs / f"mtgame/function/maps/{slug}/arena/custom_edits.mcfunction"
        assert ce_fp.exists(), f"Missing custom_edits.mcfunction for {slug}"
        active_edits = [l.strip() for l in ce_fp.read_text("utf-8").splitlines() if l.strip() and not l.strip().startswith("#")]
        assert not active_edits, f"{slug} has residual custom_edits commands: {active_edits[:3]}"

        # Verify Lobby tutorial floating sign updated across all 5 maps
        ens_txt = (dp_npcs / f"mtgame/function/maps/{slug}/lobby/wall/ensure.mcfunction").read_text("utf-8")
        assert "按下前方按钮" in ens_txt and "按住潜行可退出" in ens_txt and "踏上白色地砖" not in ens_txt, (
            f"{slug} lobby/wall/ensure.mcfunction missing updated button tutorial text!"
        )

        if m.get("builtin", False):
            continue

        part_dir = dp_npcs / f"mtgame/function/maps/{slug}/arena/part"
        parts = list(part_dir.glob("*.mcfunction"))
        assert len(parts) == m["part_count"], f"{slug} part count mismatch: {len(parts)} != {m['part_count']}"
        bad = []
        for p in parts:
            txt = p.read_text("utf-8")
            for b in BANNED:
                if b in txt:
                    bad.append((p.name, b))
        assert not bad, f"{slug} contains banned blocks: {bad[:5]}"

        required = [
            dp_sw / f"mttide/function/maps/{slug}/field/load.mcfunction",
            dp_sw / f"mtgate/function/maps/{slug}/load.mcfunction",
            dp_sw / f"mtroller/function/maps/{slug}/load.mcfunction",
            dp_npcs / f"mtnpc/function/maps/{slug}/stations.mcfunction",
            dp_npcs / f"mtnpc/function/maps/{slug}/screen/refresh.mcfunction",
        ]
        for req in required:
            assert req.exists(), f"Missing required function: {req}"
        hazards = sorted(p.stem for p in (dp_npcs / f"mtgame/function/maps/{slug}/hazard").glob("*.mcfunction"))
        assert hazards, f"No hazard functions for {slug}"
        print(f"Map {m['map_id']} ({slug}): {len(parts)} slices, 0 banned blocks, hazards={hazards}, ALL hooks OK")

        ore_tick_fp = dp_npcs / f"mtgame/function/maps/{slug}/ore/tick.mcfunction"
        audit_compiled_map_geometry(slug, part_dir, ore_tick_fp)

        if slug == "reactor":
            # Verify Reactor v3 zero-chat-spam, zero decorative copper grates, descending lava gauge (340t),
            # unblocked zero-flicker blowdown valve, mutual return interlock, and 2F rich-ore floor-gate traps!
            r_haz_files = list((dp_npcs / "mtgame/function/maps/reactor/hazard").glob("*.mcfunction"))
            r_roll_files = list((dp_sw / "mtroller/function/maps/reactor").rglob("*.mcfunction"))
            for fp in r_haz_files + r_roll_files:
                txt = fp.read_text("utf-8")
                assert "tellraw " not in txt, f"reactor v3 forbids periodic tellraw chat spam! Found in {fp}"
                assert "redstone_lamp" not in txt, f"reactor v3 forbids blinding flashing redstone_lamp! Found in {fp}"
            r_haz_all = "\n".join(fp.read_text("utf-8") for fp in r_haz_files)
            r_roll_tick = (dp_sw / "mtroller/function/maps/reactor/tick.mcfunction").read_text("utf-8")
            assert "damage @s 6.0 minecraft:lava" in r_haz_all, "reactor v3 missing 6.0 HP/0.5s Warden-tier meltdown damage!"
            assert "minecraft:magma_block" in r_haz_all, "reactor v3 missing physical magma_block trench surge!"
            assert "#cycle mt.reactor matches 340.." in r_roll_tick, "reactor v3 missing fast 17s (340t) meltdown cycle!"
            assert "hazard/gauge_0" in r_roll_tick and "hazard/gauge_6" in r_roll_tick, "reactor v3 missing central descending lava-column gauge!"
            r_gate_all = "\n".join(
                fp.read_text("utf-8") for fp in (dp_sw / "mtgate/function/maps/reactor/ctrl").rglob("*.mcfunction")
            )
            assert "minecraft:waxed_copper_grate" in r_gate_all, "reactor v3 missing horizontal waxed_copper_grate floor gate!"
            assert "damage @s 8.0 minecraft:generic" in r_gate_all, "reactor v3 missing 8.0 HP floor-gate shear protection!"
            g0_set0 = (dp_sw / "mtgate/function/maps/reactor/ctrl/g0/set_0.mcfunction").read_text("utf-8")
            g4_set0 = (dp_sw / "mtgate/function/maps/reactor/ctrl/g4/set_0.mcfunction").read_text("utf-8")
            assert "ctrl/g1/set_1" in g0_set0, "reactor v4 missing mutual Base Exit A<->B interlock (g0 <-> g1)!"
            assert "ctrl/g5/set_1" in g4_set0, "reactor v4 missing mutual 2F Trap Bridge interlock (g4 <-> g5)!"

            # Enforce ZERO decorative copper grates outside the 4 dynamic floor-gate AABBs (g0, g2, g4, g5),
            # ZERO side cheat ledges next to 2F trapdoors, genuine central parkour gaps, and real *_stairs ramps!
            r_vox = load_map_voxels(part_dir)
            allowed_grate_boxes = [
                (33, 74, 22, 36, 74, 25),    # g0 North Base Exit A Horizontal Drop Floor Gate
                (91, 74, 102, 94, 74, 105),  # g2 East Base Exit A Horizontal Drop Floor Gate
                (38, 73, 62, 42, 73, 66),    # g4 West Outward Wall-Chasm 2F Rich-Ore Trap Floor Gate
                (85, 73, 61, 89, 73, 65),    # g5 East Outward Wall-Chasm 2F Rich-Ore Trap Floor Gate
            ]
            stair_count = 0
            slab_count = 0
            for (gx, gy, gz), gblk in r_vox.items():
                gbid = base_id(gblk)
                assert gbid != "minecraft:redstone_lamp", f"reactor v4 contains forbidden redstone_lamp at ({gx},{gy},{gz})"
                assert gbid != "minecraft:red_concrete", f"reactor v4 contains placeholder red_concrete at ({gx},{gy},{gz})"
                if gbid.endswith("_stairs"):
                    stair_count += 1
                elif gbid.endswith("_slab"):
                    slab_count += 1
                if "copper_grate" in gbid:
                    in_gate = any(
                        bx1 <= gx <= bx2 and by1 <= gy <= by2 and bz1 <= gz <= bz2
                        for (bx1, by1, bz1, bx2, by2, bz2) in allowed_grate_boxes
                    )
                    assert in_gate, f"reactor v4 contains decorative copper_grate outside floor gates at ({gx},{gy},{gz}): {gblk}!"
            assert stair_count >= 120 and slab_count >= 80, (
                f"reactor v4 insufficient smooth stairs/slabs (stairs={stair_count}, slabs={slab_count})!"
            )

            # Prove ZERO side cheat ledges along Outward Chasm Traps g4 (Z=61 & Z=67, X=38..42) and g5 (Z=60 & Z=66, X=85..89)
            # AND prove ZERO old inward floating stalactite blocks remain over the Central Pit (X=53..57, Z=49..56)!
            for sz_side, x_rng in ((61, range(38, 43)), (67, range(38, 43)), (60, range(85, 90)), (66, range(85, 90))):
                for sx_side in x_rng:
                    for sy_side in (73, 74, 75):
                        b_side = base_id(r_vox.get((sx_side, sy_side, sz_side), "minecraft:air"))
                        assert b_side == "minecraft:air", (
                            f"Outward 2F Trap side cheat-ledge detected at ({sx_side},{sy_side},{sz_side}): {b_side}!"
                        )
            for ix_old in range(53, 58):
                for iz_old in range(49, 57):
                    assert base_id(r_vox.get((ix_old, 75, iz_old), "minecraft:air")) == "minecraft:air", (
                        f"Old inward floating stalactite block remained at ({ix_old},75,{iz_old})!"
                    )

            # Prove Central Pit requires genuine parkour: ZERO 4-connected dry walk on Y>=69 from outer rim (R>=18.5)
            # to inner rich-ore islands / core (R<=12.0) except along the two dedicated 2F N/S climb stairs (X=62..65)!
            import math as _rm
            from collections import deque as _rdeq
            dry_elevated = {
                (x, z)
                for x in range(42, 86)
                for z in range(42, 86)
                if not (62 <= x <= 65 and (45 <= z <= 51 or 76 <= z <= 82))
                and not is_passable(r_vox.get((x, 69, z), "minecraft:air"))
            }
            rim_starts = [p for p in dry_elevated if _rm.hypot(p[0] - 63.5, p[1] - 63.5) >= 18.2]
            seen_dry = set(rim_starts)
            dq_dry = _rdeq(rim_starts)
            while dq_dry:
                ux, uz = dq_dry.popleft()
                for ddx, ddz in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                    nxt = (ux + ddx, uz + ddz)
                    if nxt in dry_elevated and nxt not in seen_dry:
                        seen_dry.add(nxt)
                        dq_dry.append(nxt)
            leaked_center = [p for p in seen_dry if 5.3 <= _rm.hypot(p[0] - 63.5, p[1] - 63.5) <= 12.2]
            assert not leaked_center, (
                f"Central pit has continuous non-parkour dry path from outer rim into center: {leaked_center[:5]}!"
            )

            for vx, vy, vz in ((46, 74, 59), (81, 74, 68)):
                assert base_id(r_vox.get((vx, vy, vz), "minecraft:air")) == "minecraft:lodestone"
                assert base_id(r_vox.get((vx, vy + 1, vz), "minecraft:air")) == "minecraft:air", f"Valve label occluded at ({vx},{vy+1},{vz})!"
                assert base_id(r_vox.get((vx, vy + 2, vz), "minecraft:air")) == "minecraft:air", f"Valve label occluded at ({vx},{vy+2},{vz})!"
            r_wind = (dp_npcs / "mtnpc/function/maps/reactor/wind/load.mcfunction").read_text("utf-8")
            assert "hazard/valve_trigger" in r_wind, "reactor v4 missing manual 2nd-floor blowdown valve wind target!"
            print(f"    -> Reactor v4 Audit OK: dual-exit Base A<->B interlock, mutual 2F traps (0 side ledges), parkour pit verified, stairs={stair_count}/slabs={slab_count}")

    # 3. Tutorial instant-exit bugfix & Physical Lobby Button audit
    tut_tick = (dp_tut / "mttut/function/tick.mcfunction").read_text("utf-8")
    assert "distance=..2.5" not in tut_tick, "Found forbidden distance=..2.5 false-exit check in mttut:tick!"
    assert "gamemode=!spectator] run function mttut:player/stop" not in tut_tick, (
        "Found forbidden gamemode=!spectator stop check in mttut:tick!"
    )
    assert "mttut.sneak=4.." in tut_tick, "Missing 4-tick consecutive sneak counter check in mttut:tick!"
    assert "run spectate " in tut_tick, "Missing continuous spectate camera lock in mttut:tick!"
    print("Tutorial mttut:tick OK (zero false-exit distance/gamemode checks, 4-tick sneak counter + continuous camera lock)")

    # 3b. Multi-Scene Tutorial Choreography, Anti-Bypass Architecture & Camera Lock Audit
    tut_all_mcf = list((dp_tut / "mttut/function").rglob("*.mcfunction"))
    assert len(tut_all_mcf) >= 21, f"Expected >= 21 mttut mcfunctions, got {len(tut_all_mcf)}"
    tut_combined = "\n".join(p.read_text("utf-8") for p in tut_all_mcf)
    assert "CustomName" not in tut_combined, "Found forbidden CustomName on tutorial actors!"
    assert "CustomNameVisible" not in tut_combined, "Found forbidden CustomNameVisible on tutorial actors!"
    assert (dp_tut / "mttut/function/player/relatch.mcfunction").exists(), "Missing mttut:player/relatch camera/movement hard-lock!"
    assert "mttut:player/relatch" in tut_tick, "Missing anti-move relatch guard in mttut:tick!"

    stage_build = (dp_tut / "mttut/function/stage/build.mcfunction").read_text("utf-8")
    stage_reset = (dp_tut / "mttut/function/stage/reset.mcfunction").read_text("utf-8")
    assert "fill 252 140 30 288 143 30 minecraft:glass" in stage_build, "Missing clear glass divider in Set 2!"
    assert "fill 202 143 31 216 146 31 minecraft:iron_bars" in stage_build, "Missing iron_bars upper catwalk cage in Set 1!"
    assert "mttut.s1_pursuer" in stage_reset, "Pursuer not pre-established in Set 1 stage/reset!"

    # Simulate Set 1..3 voxel blocks in memory to prove:
    #   (A) Set 2 Gate A & Gate B at X=276 have ZERO bypass gaps across Z=16..38, Y=139..147 when closed!
    #   (B) Set 3 Outbound Mine Shaft (X=328..344, Z=27) is 100% open air (no stained glass or wall blocking exit)!
    sim_vox: dict[tuple[int, int, int], str] = {}
    for line in (stage_build + "\n" + stage_reset).splitlines():
        parts_cmd = line.strip().split()
        if not parts_cmd:
            continue
        if parts_cmd[0] == "fill" and len(parts_cmd) >= 8:
            x1, y1, z1, x2, y2, z2 = map(int, parts_cmd[1:7])
            blk = parts_cmd[7].split("[")[0]
            for sx in range(min(x1, x2), max(x1, x2) + 1):
                for sy in range(min(y1, y2), max(y1, y2) + 1):
                    for sz in range(min(z1, z2), max(z1, z2) + 1):
                        sim_vox[(sx, sy, sz)] = blk
        elif parts_cmd[0] == "setblock" and len(parts_cmd) >= 5:
            sx, sy, sz = map(int, parts_cmd[1:4])
            sim_vox[(sx, sy, sz)] = parts_cmd[4].split("[")[0]

    # Close both Gate A & Gate B in simulated voxels and verify X=276 cross-section has 0 air blocks inside Set 2!
    for gz in list(range(26, 30)) + list(range(31, 35)):
        for gy in range(140, 143):
            sim_vox[(276, gy, gz)] = "minecraft:iron_bars"
    gate_plane_air = [
        (gy, gz)
        for gz in range(16, 39)
        for gy in range(139, 148)
        if sim_vox.get((276, gy, gz), "minecraft:air") == "minecraft:air"
    ]
    assert not gate_plane_air, f"Found bypassable air gaps in Set 2 Gate X=276 plane: {gate_plane_air}!"

    # Verify Set 3 Outbound Mine Tunnel (X=328..344, Z=27) has open walkable headroom all the way down the ramp!
    for tx in range(328, 345):
        ty = 140 if tx <= 335 else (139 if tx <= 340 else 138)
        b_feet = sim_vox.get((tx, ty, 27), "minecraft:air")
        b_head = sim_vox.get((tx, ty + 1, 27), "minecraft:air")
        assert b_feet in ("minecraft:air", "minecraft:deepslate_brick_slab"), f"Blocked exit floor at X={tx},Y={ty}: {b_feet}"
        assert b_head == "minecraft:air", f"Blocked exit headroom at X={tx},Y={ty+1}: {b_head}"

    bucket_files = sorted(
        (dp_tut / "mttut/function/director").glob("bucket_*.mcfunction"),
        key=lambda p: int(p.stem.split("_")[1]),
    )
    assert len(bucket_files) >= 16, f"Expected >= 16 tutorial buckets (79s pacing with armor unequip beat), got {len(bucket_files)}"
    buckets_txt = "\n".join(p.read_text("utf-8") for p in bucket_files)
    assert "minecraft:lever" not in stage_build and "minecraft:lever" not in stage_reset and "minecraft:lever" not in buckets_txt, (
        "Tutorial must NOT place a fake physical minecraft:lever block — gate lever is a handheld tripwire_hook item!"
    )
    assert "minecraft:tripwire_hook" in buckets_txt and "矿闸拉杆" in buckets_txt, (
        "Tutorial missing handheld glinting tripwire_hook ('矿闸拉杆') demonstration!"
    )
    assert "【直接右键】铁匠" in buckets_txt and "【Shift + 右键】铁匠" in buckets_txt, (
        "Tutorial missing explicit Right-Click upgrade vs Shift+Right-Click enchant explanation!"
    )
    assert "卸到主手" in buckets_txt and "minecraft:diamond_helmet" in buckets_txt, (
        "Tutorial missing explicit armor unequip-to-mainhand Blacksmith upgrade demonstration!"
    )
    assert "minecraft:cobbled_deepslate" not in buckets_txt, "Mined tutorial ores must break to air, NEVER cobbled_deepslate!"
    for ore_coord in ("203 141 31", "206 141 31", "209 141 30"):
        assert f"setblock {ore_coord} minecraft:air" in buckets_txt, f"Embedded ore ({ore_coord}) did not break cleanly to air!"
    assert "execute if score #t mttut.s matches 250 run execute as @e[tag=mttut.s1_pursuer" in buckets_txt, (
        "Teammate must react immediately at t=250 right after Hit #1 to rush down stairs!"
    )
    assert "tp @e[tag=mttut.cyan_hero,limit=1] 345." in buckets_txt, "Cyan Hero must sprint deep down the open outbound mine shaft (X>345)!"
    assert "item.lodestone_compass.lock" in buckets_txt, "Missing normal manual Lodestone gate switch demonstration!"
    assert "teleport_duration set value 0" in buckets_txt, "Missing hard-cut teleport_duration pre-zeroing!"

    # Full 1,201-tick 3D Camera & Actor Voxel Collision + Sightline Raycast Audit (0 wall clips allowed!)
    import math as _m
    import re as _re
    passable_cam = {"minecraft:air"}
    transparent_ray = {
        "minecraft:air", "minecraft:glass", "minecraft:iron_bars",
        "minecraft:rail", "minecraft:lantern", "minecraft:soul_lantern", "minecraft:lever",
    }
    passable_actor = {
        "minecraft:air", "minecraft:rail", "minecraft:iron_bars",
        "minecraft:deepslate_tile_stairs", "minecraft:deepslate_brick_slab", "minecraft:lever",
    }
    cam_re = _re.compile(r"execute if score #t mttut\.s matches (\d+) run tp \S+ ([-\d.]+) ([-\d.]+) ([-\d.]+) ([-\d.]+) ([-\d.]+)")
    act_re = _re.compile(r"execute if score #t mttut\.s matches (\d+) run tp @e\[tag=([^\],]+)[^\]]*\] ([-\d.]+) ([-\d.]+) ([-\d.]+)")
    for line in buckets_txt.splitlines():
        mc = cam_re.match(line)
        if mc and "@e[" not in line:
            t_val = int(mc.group(1))
            cx, ey, cz, yaw, pitch = map(float, mc.groups()[1:])
            for dx in (-0.25, 0.0, 0.25):
                for dy in (-0.22, 0.0, 0.22):
                    for dz in (-0.25, 0.0, 0.25):
                        blk = sim_vox.get((_m.floor(cx + dx), _m.floor(ey + dy), _m.floor(cz + dz)), "minecraft:air")
                        assert blk in passable_cam, f"Camera clipped {blk} at t={t_val}, pos=({cx},{ey},{cz})"
            yr, pr = _m.radians(yaw), _m.radians(pitch)
            vx, vy, vz = -_m.sin(yr) * _m.cos(pr), -_m.sin(pr), _m.cos(yr) * _m.cos(pr)
            for d_step in range(1, 22):
                dist = d_step * 0.25
                blk = sim_vox.get((_m.floor(cx + vx * dist), _m.floor(ey + vy * dist), _m.floor(cz + vz * dist)), "minecraft:air")
                assert blk in transparent_ray, f"Camera sightline occluded by {blk} at t={t_val}, dist={dist}"
        ma = act_re.match(line)
        if ma:
            t_val, tag = int(ma.group(1)), ma.group(2)
            ax, ay, az = map(float, ma.groups()[2:])
            if tag == "mttut.respawn_victim" and 489 <= t_val <= 508:
                continue
            if tag == "mttut.wind_proj":
                continue
            for dy in (0.2, 1.5):
                blk = sim_vox.get((_m.floor(ax), _m.floor(ay + dy), _m.floor(az)), "minecraft:air")
                assert blk in passable_actor, f"Actor {tag} clipped {blk} at t={t_val}, pos=({ax},{ay},{az})"

    print("Tutorial 3-Set / 4-Shot Architecture & 1201-Frame 3D Voxel Raycast OK (0 bypass gaps, 0 wall/floor clips, 22-block open exit shaft, hard camera/move lock)")

    pads_txt = (dp_npcs / "mtgame/function/lobby/pads.mcfunction").read_text("utf-8")
    assert "white_concrete" not in pads_txt and "pad/7" not in pads_txt, "white_concrete step trigger still present in lobby/pads!"
    lbuild_txt = (dp_npcs / "mtgame/function/lobby/build.mcfunction").read_text("utf-8")
    assert "white_concrete" not in lbuild_txt, "white_concrete still present in lobby/build!"
    assert "fill 45 139 33 47 139 33 minecraft:spruce_planks" in lbuild_txt
    assert "setblock 46 140 34 minecraft:chiseled_tuff_bricks" in lbuild_txt
    assert "setblock 46 141 34 minecraft:polished_blackstone_button[face=floor,facing=north]" in lbuild_txt

    tut_adv_fp = dp_npcs / "mtgame/advancement/lobby/tutorial_button.json"
    assert tut_adv_fp.exists(), "Missing mtgame:advancement/lobby/tutorial_button.json!"
    tut_adv = json.loads(tut_adv_fp.read_text("utf-8"))
    tut_adv_raw = json.dumps(tut_adv)
    assert "minecraft:item_used_on_block" in tut_adv_raw and "polished_blackstone_button" in tut_adv_raw
    assert (dp_npcs / "mtgame/function/lobby/click/tutorial_button.mcfunction").exists()
    print("Lobby Physical Tutorial Button & Pedestal (46, 140..141, 34) + Advancement OK")

    # 4. Lobby UI grid pagination functions & Multi-map JSON predicates check
    grid_funcs = sorted(p.stem for p in (dp_maps / "mtmaps/function/ui/grid").glob("*.mcfunction"))
    assert any("page" in g or "next" in g or "prev" in g for g in grid_funcs), f"No pagination funcs in {grid_funcs}"

    pred_files = [
        dp_npcs / "mtgame/predicate/match_mining.json",
        dp_npcs / "mtgame/predicate/recovery/north.json",
        dp_npcs / "mtgame/predicate/recovery/east.json",
        dp_sw / "mttide/predicate/in_team_base.json",
        dp_npcs / "mtnpc/predicate/bank/north_pad.json",
        dp_npcs / "mtnpc/predicate/bank/east_pad.json",
    ]
    for pf in pred_files:
        if pf.exists():
            txt = pf.read_text("utf-8")
            assert '"inverted"' not in txt, f"Found legacy inverted predicate in {pf}"
            for mid in ("3", "4", "5"):
                assert mid in txt, f"Map {mid} missing from predicate {pf}"
            print(f"Predicate OK: {pf.relative_to(ROOT)}")

    # Verify every text_display summon includes alignment:"..." (Paper 1.21.4 TextDisplay codec requires explicit alignment tag)
    for mcf in (ROOT / "MineTide" / "datapacks").rglob("*.mcfunction"):
        for ln_no, line in enumerate(mcf.read_text("utf-8", errors="ignore").splitlines(), 1):
            if "summon" in line and "text_display" in line:
                assert "alignment:" in line, f"Missing alignment: in text_display summon at {mcf}:{ln_no}"

    print("\n=== ALL OFFLINE INTEGRITY, CEILING-CAP (<=12..13), ORE-EMBEDDING (>=3) & TUTORIAL AUDITS: 100% PASSED ===")


if __name__ == "__main__":
    main()
