"""
Wave 1 Datapack Multi-Map Decoupling Script for MineTide (Paper 1.21.4).
Idempotently upgrades the 4 datapacks from 2-map hardcoding to N-map architecture (1..16 + 99=random)
and expands arena bounds to [-32..159, 32..126, -32..159] (12x12 chunks, strictly below Lobby Y>=128).
"""
import os
import json

ROOT = r"E:\MC\HMCL\MineTide-Server"
DP = os.path.join(ROOT, "MineTide", "datapacks")

# Universal Arena Envelope:
#   X: -32 .. 159 (width 192 = 12 chunks: -32, -16, 0, 16, 32, 48, 64, 80, 96, 112, 128, 144)
#   Y:  32 .. 126 (height 95, max Y < 127, strictly below Lobby safety box Y=128..168 & Lobby floor Y=139)
#   Z: -32 .. 159 (depth 192 = 12 chunks)
CHUNK_COORDS = list(range(-32, 160, 16))  # 12 values: -32..144
ARENA_SEL_FULL = "x=-32,y=32,z=-32,dx=191,dy=94,dz=191"

def write_lf(path: str, content: str):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(content.rstrip("\n") + "\n")

def patch_random_sentinel():
    """Migrate Random Map #choice sentinel from 3 to 99 so 3, 4, 5... are real Map IDs."""
    # 1. ui/random.mcfunction
    p_rand = os.path.join(DP, "minetide_maps/data/mtmaps/function/ui/random.mcfunction")
    with open(p_rand, "r", encoding="utf-8") as f:
        txt = f.read()
    txt = txt.replace("scoreboard players set #choice mt.maps 3", "scoreboard players set #choice mt.maps 99")
    write_lf(p_rand, txt)

    # 2. ui/paint.mcfunction
    p_paint = os.path.join(DP, "minetide_maps/data/mtmaps/function/ui/paint.mcfunction")
    with open(p_paint, "r", encoding="utf-8") as f:
        txt = f.read()
    txt = txt.replace("score #choice mt.maps matches 3 ", "score #choice mt.maps matches 99 ")
    write_lf(p_paint, txt)

    # 3. ui/dispatch.mcfunction
    p_disp = os.path.join(DP, "minetide_maps/data/mtmaps/function/ui/dispatch.mcfunction")
    write_lf(p_disp, "\n".join([
        "execute if score @s mt.map matches 1 run function mtmaps:ui/classic",
        "execute if score @s mt.map matches 2 run function mtmaps:ui/shaft",
        "execute if score @s mt.map matches 99 run function mtmaps:ui/random",
        "scoreboard players set @s mt.map 0",
    ]))

    # 4. ui/load.mcfunction
    p_load = os.path.join(DP, "minetide_maps/data/mtmaps/function/ui/load.mcfunction")
    write_lf(p_load, "\n".join([
        "scoreboard objectives add mt.maps dummy",
        "scoreboard objectives add mt.map trigger",
        "execute unless score #choice mt.maps matches 1..2 unless score #choice mt.maps matches 99 run scoreboard players set #choice mt.maps 1",
        "execute unless score #active mt.maps matches 1..2 run scoreboard players set #active mt.maps 1",
        "scoreboard players set #paint mt.maps 0",
        "scoreboard players set #pulse mt.maps 20",
        'data modify storage mtmaps:wall catalog set value [{"route":"classic","choice":1,"label":"minetide.mapmenu.classic","fallback":"怪潮矿井"},{"route":"shaft","choice":2,"label":"minetide.mapmenu.shaft","fallback":"双路矿井"}]',
        "scoreboard players set #wallpage mt.maps 0",
        "scoreboard players set #four mt.maps 4",
    ]))

    # 5. select_round.mcfunction
    p_sel = os.path.join(DP, "minetide_maps/data/mtmaps/function/select_round.mcfunction")
    write_lf(p_sel, "\n".join([
        "scoreboard players operation #next mt.maps = #choice mt.maps",
        "execute if score #choice mt.maps matches 99 store result score #next mt.maps run random value 1..2",
        'execute if score #next mt.maps matches 1 run tellraw @a[tag=mtg.member] {"translate":"minetide.mapmenu.round","fallback":"本局地图：%s","color":"gold","with":[{"translate":"minetide.mapmenu.classic","fallback":"怪潮矿井","color":"aqua"}]}',
        'execute if score #next mt.maps matches 2 run tellraw @a[tag=mtg.member] {"translate":"minetide.mapmenu.round","fallback":"本局地图：%s","color":"gold","with":[{"translate":"minetide.mapmenu.shaft","fallback":"双路矿井","color":"aqua"}]}',
    ]))
    print("[OK] Migrated Random Map sentinel #choice=3 -> #choice=99")

def patch_build_guards():
    """Expand '#build mt.maps matches 1..2' to 'matches 1..16' across all subsystem tick/guard functions."""
    rels = [
        "minetide_npcs/data/mtgame/function/match/cancel_start.mcfunction",
        "minetide_npcs/data/mtguard/function/ensure.mcfunction",
        "minetide_npcs/data/mtguard/function/heartbeat.mcfunction",
        "minetide_npcs/data/mtguard/function/tick.mcfunction",
        "minetide_npcs/data/mtnpc/function/tick.mcfunction",
        "minetide_switchyard/data/mtgate/function/tick.mcfunction",
        "minetide_switchyard/data/mtroller/function/tick.mcfunction",
        "minetide_switchyard/data/mttide/function/tick.mcfunction",
    ]
    patched = 0
    for rel in rels:
        fp = os.path.join(DP, rel.replace("/", os.sep))
        with open(fp, "r", encoding="utf-8") as f:
            txt = f.read()
        new_txt = txt.replace("#build mt.maps matches 1..2", "#build mt.maps matches 1..16")
        if new_txt != txt:
            patched += 1
        write_lf(fp, new_txt)
    print(f"[OK] Expanded #build mt.maps matches 1..16 across {len(rels)} guard files (updated={patched})")

def patch_forceload_and_arena_bounds():
    """Expand arena forceloading to 12x12 chunks (-32..144 -> blocks -32..159) and entity selectors to [-32..159, 32..126, -32..159]."""
    def cname(c: int) -> str:
        return f"m{abs(c)}" if c < 0 else str(c)

    # 1. mtgame:arena/claim, release, work, wait_for_chunks
    claim_lines = []
    release_lines = []
    work_lines = []
    for cz in CHUNK_COORDS:
        for cx in CHUNK_COORDS:
            tk = f"#c{cname(cx)}_{cname(cz)}"
            claim_lines.append(f"execute store success score {tk} mtg.tickets run forceload add {cx} {cz}")
            release_lines.append(f"execute if score {tk} mtg.tickets matches 1 run forceload remove {cx} {cz}")
            work_lines.append(f"execute unless loaded {cx} 78 {cz} run return run function mtgame:arena/wait_for_chunks")
    claim_lines.append("scoreboard players set #held mtg.match 1")
    release_lines.append("scoreboard players set #held mtg.match 0")
    work_lines.extend([
        "execute if score #build mt.maps matches 1..16 run return run function mtengine:build_tick",
        "execute if score #op mtg.match matches 1 run return run function mtgame:match/begin",
        "function mtgame:arena/clear_arrows",
        "function mtgame:arena/step",
    ])

    write_lf(os.path.join(DP, "minetide_npcs/data/mtgame/function/arena/claim.mcfunction"), "\n".join(claim_lines))
    write_lf(os.path.join(DP, "minetide_npcs/data/mtgame/function/arena/release.mcfunction"), "\n".join(release_lines))
    write_lf(os.path.join(DP, "minetide_npcs/data/mtgame/function/arena/work.mcfunction"), "\n".join(work_lines))
    write_lf(os.path.join(DP, "minetide_npcs/data/mtgame/function/arena/wait_for_chunks.mcfunction"), "forceload add -32 -32 159 159")

    # 2. mttide:world/claim, resume, unclaim, warmup
    w_claim = []
    w_unclaim = []
    w_resume = [
        "execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0",
        "scoreboard players set #resume mt.wave 200",
        "execute unless score #total mt.wave matches 1.. run function mttide:world/legacy_quota",
        "function mttide:world/split_quota",
        "execute if score #phase mtg.match matches 1 run function mttide:world/strength",
        "execute as @e[type=minecraft:husk,tag=mt_tide,tag=!mt_fixed_runner,distance=0..] if score @s mt.id = #round mt.wave at @s run function mttide:mob/migrate",
        "execute as @e[type=minecraft:husk,tag=mt_tide,tag=mt_fixed_runner,tag=!mt.husk_gear,nbt=!{Health:0f},distance=0..] if score @s mt.id = #round mt.wave at @s run function mttide:mob/strength",
        "scoreboard players operation #expected mt.wave = #alive mt.wave",
    ]
    for ix, cx in enumerate(CHUNK_COORDS):
        for iz, cz in enumerate(CHUNK_COORDS):
            hk = f"#c{ix}_{iz}"
            w_claim.append(f"execute store success score {hk} mt.hold run forceload add {cx} {cz}")
            w_unclaim.append(f"execute if score {hk} mt.hold matches 1 run forceload remove {cx} {cz}")
            w_unclaim.append(f"scoreboard players set {hk} mt.hold 0")
            w_resume.append(f"execute if score {hk} mt.hold matches 1 run forceload add {cx} {cz}")
            w_resume.append(f"execute unless score {hk} mt.hold matches 1 store success score {hk} mt.hold run forceload add {cx} {cz}")

    write_lf(os.path.join(DP, "minetide_switchyard/data/mttide/function/world/claim.mcfunction"), "\n".join(w_claim))
    write_lf(os.path.join(DP, "minetide_switchyard/data/mttide/function/world/unclaim.mcfunction"), "\n".join(w_unclaim))
    write_lf(os.path.join(DP, "minetide_switchyard/data/mttide/function/world/resume.mcfunction"), "\n".join(w_resume))

    # Update selector bounding boxes in shared engine/subsystem functions (strictly Y<=126, never touching Lobby Y>=128)
    selector_files = [
        "minetide_npcs/data/mtengine/function/clear.mcfunction",
        "minetide_npcs/data/mtengine/function/commit.mcfunction",
        "minetide_npcs/data/mtgame/function/arena/clear_arrows.mcfunction",
        "minetide_npcs/data/mtnpc/function/wind/needed.mcfunction",
        "minetide_npcs/data/mtnpc/function/wind/tick.mcfunction",
        "minetide_switchyard/data/mtchase/function/radar.mcfunction",
        "minetide_switchyard/data/mtgate/function/players.mcfunction",
        "minetide_switchyard/data/mtgate/function/match/players.mcfunction",
        "minetide_switchyard/data/mtgate/function/work/eligible.mcfunction",
        "minetide_switchyard/data/mttide/function/hud/update.mcfunction",
        "minetide_switchyard/data/mttide/function/pursuit/lane_ok.mcfunction",
        "minetide_switchyard/data/mttide/function/pursuit/players.mcfunction",
        "minetide_switchyard/data/mttide/function/release/e.mcfunction",
        "minetide_switchyard/data/mttide/function/release/n.mcfunction",
        "minetide_switchyard/data/mttide/function/world/tick.mcfunction",
    ]
    for rel in selector_files:
        fp = os.path.join(DP, rel.replace("/", os.sep))
        with open(fp, "r", encoding="utf-8") as f:
            txt = f.read()
        txt = txt.replace("x=0,y=32,z=0,dx=127,dy=79,dz=127", ARENA_SEL_FULL)
        txt = txt.replace("x=0,y=64,z=0,dx=127,dy=47,dz=127", ARENA_SEL_FULL)
        if rel.endswith("mtengine/function/commit.mcfunction"):
            txt = txt.replace(
                "execute if score #active mt.maps matches 1 run fill 22 112 107 27 112 107 minecraft:air",
                "execute unless score #active mt.maps matches 2 run fill 22 112 107 27 112 107 minecraft:air",
            )
        write_lf(fp, txt)
    print(f"[OK] Expanded chunk forceloads (-32..144, 144 chunks) & {len(selector_files)} arena selector files to [{ARENA_SEL_FULL}]")

def patch_json_predicates():
    """Replace inverted(range: 2) on Map 1 predicate branch with explicit range: 1 so Maps 3/4/5 don't match Map 1 coordinates."""
    pred_rels = [
        "minetide_npcs/data/mtgame/predicate/match_mining.json",
        "minetide_npcs/data/mtgame/predicate/recovery/north.json",
        "minetide_npcs/data/mtgame/predicate/recovery/east.json",
        "minetide_npcs/data/mtgame/predicate/recovery/enemy_north.json",
        "minetide_npcs/data/mtgame/predicate/recovery/enemy_east.json",
        "minetide_npcs/data/mtnpc/predicate/bank/north_pad.json",
        "minetide_npcs/data/mtnpc/predicate/bank/east_pad.json",
        "minetide_switchyard/data/mttide/predicate/in_team_base.json",
    ]
    explicit_map1_cond = {
        "condition": "minecraft:value_check",
        "value": {
            "type": "minecraft:score",
            "target": {"type": "minecraft:fixed", "name": "#active"},
            "score": "mt.maps",
        },
        "range": 1,
    }
    fixed_count = 0
    for rel in pred_rels:
        fp = os.path.join(DP, rel.replace("/", os.sep))
        with open(fp, "r", encoding="utf-8") as f:
            data = json.load(f)
        terms = data.get("terms", [])
        if terms and terms[0].get("condition") == "minecraft:all_of":
            first_sub = terms[0]["terms"][0]
            if first_sub.get("condition") == "minecraft:inverted" or first_sub.get("range") == 1:
                terms[0]["terms"][0] = explicit_map1_cond
                fixed_count += 1
        write_lf(fp, json.dumps(data, ensure_ascii=False, separators=(",", ":")))
    print(f"[OK] Fixed {fixed_count}/{len(pred_rels)} JSON predicates from inverted(range:2) to explicit range:1")

if __name__ == "__main__":
    patch_random_sentinel()
    patch_build_guards()
    patch_forceload_and_arena_bounds()
    patch_json_predicates()
    print("=== ALL DATAPACK MULTI-MAP DECOUPLING PATCHES APPLIED SUCCESSFULLY ===")
