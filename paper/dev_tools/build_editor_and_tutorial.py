"""
Deploys two major MineTide upgrades into `E:\\MC\\HMCL\\MineTide-Server`:
1. Map Preview & Creative Editor Mode (`mtgame:editor/*` + Lobby East Wall `[预览 / 编辑]` button + unrestricted gamemode switching + `EditorPersistence` integration).
2. 60-Second Continuous Story Animated Tutorial (`MineTide/datapacks/minetide_tutorial`, namespace `mttut`) replacing the legacy 22-line `tellraw` & lectern rulebook.
"""
from __future__ import annotations

import json
import math
import os
import shutil
import uuid
from pathlib import Path

ROOT = Path(r"E:\MC\HMCL\MineTide-Server")
DP_ROOT = ROOT / "MineTide" / "datapacks"
NPCS_DATA = DP_ROOT / "minetide_npcs" / "data"
TUT_DP = DP_ROOT / "minetide_tutorial"
TUT_DATA = TUT_DP / "data"


def write_lf(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(content.rstrip("\n") + "\n")


def det_uuid(seed: str) -> tuple[str, str]:
    u = uuid.uuid5(uuid.NAMESPACE_OID, f"minetide_v2:{seed}")
    b = u.bytes
    ints = [int.from_bytes(b[i : i + 4], "big", signed=True) for i in range(0, 16, 4)]
    return str(u), f"[I;{ints[0]},{ints[1]},{ints[2]},{ints[3]}]"


# ==============================================================================
# PART 1: PREVIEW / CREATIVE EDITOR MODE & LOBBY CLEANUP
# ==============================================================================

MAP_TELEPORTS = {
    1: {
        "slug": "classic",
        "name": "怪潮矿井",
        "center": "40.5 82.0 88.5 180 15",
        "north": "40.5 78.0 24.5 0 0",
        "east": "104.5 78.0 88.5 90 0",
    },
    2: {
        "slug": "shaft",
        "name": "双路矿井",
        "center": "64.5 86.0 49.5 0 20",
        "north": "41.5 78.0 115.5 180 0",
        "east": "87.5 78.0 115.5 180 0",
    },
    3: {
        "slug": "reactor",
        "name": "熔核深井",
        "center": "54.5 75.0 45.5 -35 15",
        "north": "15.5 77.0 16.5 -90 0",
        "east": "112.5 77.0 111.5 90 0",
    },
    4: {
        "slug": "cryolab",
        "name": "超导磁浮所",
        "center": "51.5 71.0 52.5 -40 12",
        "north": "11.5 76.0 63.5 -90 0",
        "east": "116.5 76.0 64.5 90 0",
    },
    5: {
        "slug": "collider",
        "name": "量子对撞环",
        "center": "54.5 75.0 50.5 -35 18",
        "north": "63.5 76.0 12.5 0 0",
        "east": "64.5 76.0 115.5 180 0",
    },
}


def deploy_editor_and_lobby_hooks() -> None:
    mtgame_fn = NPCS_DATA / "mtgame" / "function"
    mtgame_adv = NPCS_DATA / "mtgame" / "advancement"
    mteng_fn = NPCS_DATA / "mtengine" / "function"

    # 1. Free-roam & Gamemode unlock in `lobby/contain.mcfunction`
    write_lf(
        mtgame_fn / "lobby" / "contain.mcfunction",
        "\n".join([
            "execute if entity @s[tag=mtg.editor] run return 0",
            "execute if entity @s[tag=mttut.watching] run return 0",
            "execute if entity @s[gamemode=creative] run return 0",
            "execute if entity @s[gamemode=spectator] run return 0",
            "execute unless dimension minecraft:overworld run return run execute in minecraft:overworld run tp @s 40.5 140 24.5 180 0",
            "execute unless entity @s[x=29,y=139,z=13,dx=22,dy=10,dz=22] run tp @s 40.5 140 24.5 180 0",
        ]),
    )

    # 2. Update `maps/*/lobby/tick.mcfunction` across all 5 maps:
    #    - Remove lectern rulebook placement & book_burden spam
    #    - Ensure (45..47, 139, 33) white_concrete is replaced by spruce_planks
    #    - Ensure tutorial pedestal (46, 140, 34) chiseled_tuff_bricks & physical button (46, 141, 34) polished_blackstone_button stay intact
    #    - Only snap match spectators (`tag=mtg.watch`) back when `#phase == 0`, NEVER manual spectators/editors/tutorial viewers!
    pedestal_guard_lines = [
        "execute if loaded 46 139 33 if block 46 139 33 minecraft:white_concrete run fill 45 139 33 47 139 33 minecraft:spruce_planks",
        "execute if loaded 46 140 34 unless block 46 140 34 minecraft:chiseled_tuff_bricks run setblock 46 140 34 minecraft:chiseled_tuff_bricks",
        "execute if loaded 46 141 34 unless block 46 141 34 minecraft:polished_blackstone_button run setblock 46 141 34 minecraft:polished_blackstone_button[face=floor,facing=north]",
    ]
    for mid, info in MAP_TELEPORTS.items():
        slug = info["slug"]
        tick_fp = mtgame_fn / "maps" / slug / "lobby" / "tick.mcfunction"
        lines = tick_fp.read_text("utf-8").splitlines()
        new_lines = []
        for l in lines:
            if (
                "place_rulebook" in l
                or "book_burden" in l
                or "book_interval" in l
                or "46 140 34" in l
                or "46 141 34" in l
                or "46 139 33" in l
            ):
                continue
            if "as @a[tag=mtg.member,gamemode=spectator] run function mtgame:lobby/return" in l:
                new_lines.append(
                    "execute if score #phase mtg.match matches 0 as @a[tag=mtg.member,tag=mtg.watch,tag=!mtg.editor,tag=!mttut.watching,gamemode=spectator] run function mtgame:lobby/return"
                )
                continue
            new_lines.append(l)
        for offset_i, gl in enumerate(pedestal_guard_lines):
            new_lines.insert(4 + offset_i, gl)
        write_lf(tick_fp, "\n".join(new_lines))

        # Update `maps/*/lobby/wall/install.mcfunction`: remove lectern book edit & kill mtwall.v5 on reinstall so new East Wall button renders
        inst_fp = mtgame_fn / "maps" / slug / "lobby" / "wall" / "install.mcfunction"
        inst_lines = [
            l for l in inst_fp.read_text("utf-8").splitlines()
            if "written_book_content" not in l and "kill @e[tag=mtwall.v5]" not in l and "00d4714c-be53-57e3-81ba-26178cc3dc3a" not in l
        ]
        # Insert `kill @e[tag=mtwall.v5]` and `kill 00d4714c-...` right before `function mtgame:lobby/wall/ensure`
        ens_idx = next((i for i, l in enumerate(inst_lines) if "mtgame:lobby/wall/ensure" in l), len(inst_lines))
        inst_lines.insert(ens_idx, "kill 00d4714c-be53-57e3-81ba-26178cc3dc3a")
        inst_lines.insert(ens_idx, "kill @e[tag=mtwall.v5]")
        write_lf(inst_fp, "\n".join(inst_lines))

        # Update `maps/*/lobby/wall/ensure.mcfunction`: update floating sign `00d4714c-be53-57e3-81ba-26178cc3dc3a` for button-based tutorial
        ens_fp = mtgame_fn / "maps" / slug / "lobby" / "wall" / "ensure.mcfunction"
        ens_txt = ens_fp.read_text("utf-8")
        new_pad7_line = (
            'execute unless entity 00d4714c-be53-57e3-81ba-26178cc3dc3a run summon minecraft:text_display 46.500 142.040 34.940 '
            '{UUID:[I;13922636,-1101834269,-2118506985,-1933321158],Tags:["mtg.panel","mtg.panel_pad_7"],Invulnerable:1b,'
            'Rotation:[180f,0f],billboard:"fixed",alignment:"center",line_width:280,background:0,shadow:1b,brightness:{block:15,sky:15},'
            'text:"[\\"\\",{\\"text\\":\\"新手教学\\",\\"bold\\":true,\\"color\\":\\"aqua\\"},\\"\\\\n\\",'
            '{\\"text\\":\\"按下前方按钮\\",\\"bold\\":false,\\"color\\":\\"white\\"},\\"\\\\n\\",'
            '{\\"text\\":\\"观看实战动画\\",\\"bold\\":false,\\"color\\":\\"white\\"},\\"\\\\n\\",'
            '{\\"text\\":\\"按住潜行可退出\\",\\"bold\\":false,\\"color\\":\\"gray\\"}]",'
            'transformation:{scale:[0.83f,0.83f,1f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}'
        )
        updated_ens = []
        for l in ens_txt.splitlines():
            if "00d4714c-be53-57e3-81ba-26178cc3dc3a" in l:
                updated_ens.append(new_pad7_line)
            else:
                updated_ens.append(l)
        write_lf(ens_fp, "\n".join(updated_ens))

        # Update `maps/*/lobby/menu.mcfunction`: replace [玩法手册] with [新手教学], add [预览/编辑], and show Editor toolbar if `tag=mtg.editor`
        menu_fp = mtgame_fn / "maps" / slug / "lobby" / "menu.mcfunction"
        menu_lines = []
        for l in menu_fp.read_text("utf-8").splitlines():
            if "mtgame:editor/toolbar" in l:
                continue
            if "/trigger mt.menu set 7" in l:
                menu_lines.append(
                    'tellraw @s ["",{"text":"[新手教学] ","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 7"}},'
                    '{"text":"[预览/编辑] ","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 17"}},'
                    '{"translate":"minetide.text.a648a05479e3","fallback":"[游戏设置] ","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 8"}}]'
                )
            elif "mt.menu set 15" in l:
                continue
            else:
                menu_lines.append(l)
        menu_lines.append('execute if entity @s[tag=mtg.editor] run function mtgame:editor/toolbar')
        write_lf(menu_fp, "\n".join(menu_lines))

        # Ensure `maps/<slug>/arena/custom_edits.mcfunction` exists
        ce_fp = mtgame_fn / "maps" / slug / "arena" / "custom_edits.mcfunction"
        if not ce_fp.exists():
            write_lf(ce_fp, f"# Auto-generated Creative Editor block patches for map {mid} ({slug})\n")

    # 3. Remove white_concrete step-pad trigger in `lobby/pads.mcfunction` and restore spruce_planks + physical tutorial button in `lobby/build.mcfunction`
    pads_fp = mtgame_fn / "lobby" / "pads.mcfunction"
    pads_lines = [
        l for l in pads_fp.read_text("utf-8").splitlines()
        if "white_concrete" not in l and "lobby/pad/7" not in l
    ]
    write_lf(pads_fp, "\n".join(pads_lines))

    lb_fp = mtgame_fn / "lobby" / "build.mcfunction"
    lb_lines = []
    for l in lb_fp.read_text("utf-8").splitlines():
        if "place_rulebook" in l or "46 140 34" in l or "46 141 34" in l:
            continue
        if "fill 45 139 33 47 139 33 minecraft:white_concrete" in l:
            lb_lines.append("fill 45 139 33 47 139 33 minecraft:spruce_planks")
        else:
            lb_lines.append(l)
    lb_lines.append("setblock 46 140 34 minecraft:chiseled_tuff_bricks")
    lb_lines.append("setblock 46 141 34 minecraft:polished_blackstone_button[face=floor,facing=north]")
    write_lf(lb_fp, "\n".join(lb_lines))

    write_lf(
        mtgame_fn / "lobby" / "place_rulebook.mcfunction",
        "\n".join([
            "setblock 46 140 34 minecraft:chiseled_tuff_bricks",
            "setblock 46 141 34 minecraft:polished_blackstone_button[face=floor,facing=north]",
        ]),
    )
    write_lf(mtgame_fn / "lobby" / "rules.mcfunction", "function mttut:player/start")

    # Physical Tutorial Button Advancement (`mtgame:lobby/tutorial_button`) at exact block (46, 141, 34)
    # Combines `minecraft:item_used_on_block` + `minecraft:default_block_use` (1.21.4 empty-hand button interaction) via OR requirements
    btn_loc_cond = [
        {
            "condition": "minecraft:location_check",
            "predicate": {
                "dimension": "minecraft:overworld",
                "position": {
                    "x": {"min": 46.0, "max": 46.9999},
                    "y": {"min": 141.0, "max": 141.9999},
                    "z": {"min": 34.0, "max": 34.9999},
                },
                "block": {"blocks": "minecraft:polished_blackstone_button"},
            },
        }
    ]
    tut_btn_adv = {
        "criteria": {
            "use_item": {
                "trigger": "minecraft:item_used_on_block",
                "conditions": {"location": btn_loc_cond},
            },
            "use_block": {
                "trigger": "minecraft:default_block_use",
                "conditions": {"location": btn_loc_cond},
            },
        },
        "requirements": [["use_item", "use_block"]],
        "rewards": {"function": "mtgame:lobby/click/tutorial_button"},
    }
    write_lf(
        mtgame_adv / "lobby" / "tutorial_button.json",
        json.dumps(tut_btn_adv, ensure_ascii=False, separators=(",", ":")),
    )
    write_lf(
        mtgame_fn / "lobby" / "click" / "tutorial_button.mcfunction",
        "\n".join([
            "advancement revoke @s only mtgame:lobby/tutorial_button",
            "function mttut:player/start",
        ]),
    )

    cmt_fp = mteng_fn / "commit.mcfunction"
    cmt_lines = [l for l in cmt_fp.read_text("utf-8").splitlines() if "place_rulebook" not in l]
    write_lf(cmt_fp, "\n".join(cmt_lines))

    # 4. Replay saved custom block edits automatically in `mtgame:arena/corners.mcfunction`
    corners_fp = mtgame_fn / "arena" / "corners.mcfunction"
    c_lines = [l for l in corners_fp.read_text("utf-8").splitlines() if "#apply_edits" not in l]
    c_lines.insert(0, "scoreboard players set #apply_edits mtg.match 1")
    write_lf(corners_fp, "\n".join(c_lines))

    # 5. Hook `#op == 3` (Editor Map Build completion) in `mtgame:arena/work.mcfunction`
    work_fp = mtgame_fn / "arena" / "work.mcfunction"
    w_lines = [l for l in work_fp.read_text("utf-8").splitlines() if "mtgame:editor/on_built" not in l]
    b_idx = next(i for i, l in enumerate(w_lines) if "mtengine:build_tick" in l)
    w_lines.insert(b_idx + 1, "execute if score #op mtg.match matches 3 run return run function mtgame:editor/on_built")
    write_lf(work_fp, "\n".join(w_lines))

    # 6. Support `/trigger mt.exit` from Editor & Tutorial in `lobby/practice_exit.mcfunction`
    pexit_fp = mtgame_fn / "lobby" / "practice_exit.mcfunction"
    pe_lines = [
        l for l in pexit_fp.read_text("utf-8").splitlines()
        if "mtgame:editor/leave" not in l and "mttut:player/stop" not in l
    ]
    pe_lines.insert(1, "execute if entity @s[tag=mttut.watching] run return run function mttut:player/stop")
    pe_lines.insert(2, "execute if entity @s[tag=mtg.editor] run return run function mtgame:editor/leave")
    write_lf(pexit_fp, "\n".join(pe_lines))

    # 7. Clean up `mtg.editor` tag if a match or single-player practice begins
    for mfn in ("start.mcfunction", "practice.mcfunction"):
        mfp = mtgame_fn / "match" / mfn
        mlines = [l for l in mfp.read_text("utf-8").splitlines() if "mtg.editor" not in l]
        mlines.insert(1, "execute as @a[tag=mtg.editor,tag=!mtg.play] run function mtgame:editor/leave")
        mlines.insert(2, "tag @a[tag=mtg.editor] remove mtg.editor")
        write_lf(mfp, "\n".join(mlines))

    # 8. Add East Wall 3D Button `[预览 / 编辑]` (`command_17`) to `lobby/wall/controls.mcfunction`
    ctrl_fp = mtgame_fn / "lobby" / "wall" / "controls.mcfunction"
    ctrl_lines = []
    for l in ctrl_fp.read_text("utf-8").splitlines():
        if "command_17" in l:
            continue
        # Shift command_16 from 141.332 -> 141.432 and command_10 from 140.582 -> 140.832 in column Z=22
        if "e2886128-856e-5160-8ba4-0f37f412215c" in l:
            l = l.replace("141.332", "141.432")
        elif "0c437734-1dc8-5aa6-ac19-a02abece2e64" in l:
            l = l.replace("141.380", "141.480")
        elif "3224e8ae-2cc3-5fe9-b979-72e71404c04c" in l:
            l = l.replace("141.315", "141.415")
        elif "90e86a17-34de-5b3d-8b23-31067c822940" in l:
            l = l.replace("140.582", "140.832")
        elif "2764979f-ad12-521d-956d-72491a283498" in l:
            l = l.replace("140.630", "140.880")
        elif "de737e90-17ac-5cf3-8e2e-b25a150c9aab" in l:
            l = l.replace("140.565", "140.815")
        ctrl_lines.append(l)

    bg_u, bg_ia = det_uuid("wall_cmd17_bg")
    tx_u, tx_ia = det_uuid("wall_cmd17_tx")
    in_u, in_ia = det_uuid("wall_cmd17_in")
    cmd17_lines = [
        f'execute unless entity {bg_u} run summon minecraft:block_display 50.935 140.242 19.992 {{UUID:{bg_ia},Tags:["mtwall.v5","mtwall.command_17_bg"],Invulnerable:1b,block_state:{{Name:"minecraft:gray_concrete"}},brightness:{{block:15,sky:15}},transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.024f,0.365f,4.015f]}}}}',
        f'execute unless entity {tx_u} run summon minecraft:text_display 50.903 140.290 22.000 {{UUID:{tx_ia},Tags:["mtwall.v5","mtwall.command_17"],Invulnerable:1b,Rotation:[90f,0f],billboard:"fixed",alignment:"center",line_width:256,background:0,shadow:1b,brightness:{{block:15,sky:15}},transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.02f,1.02f,1f]}},text:"{{\\"text\\":\\"预览 / 编辑\\",\\"color\\":\\"aqua\\",\\"bold\\":true}}"}}',
        f'execute unless entity {in_u} run summon minecraft:interaction 52.820 140.225 22.000 {{UUID:{in_ia},Tags:["mtwall.v5","mtg.panel_command_17"],Invulnerable:1b,width:4.04f,height:0.392f,response:1b}}',
    ]
    c10_idx = next(i for i, l in enumerate(ctrl_lines) if "de737e90-17ac-5cf3-8e2e-b25a150c9aab" in l)
    ctrl_lines = ctrl_lines[: c10_idx + 1] + cmd17_lines + ctrl_lines[c10_idx + 1 :]
    write_lf(ctrl_fp, "\n".join(ctrl_lines))

    write_lf(
        mtgame_adv / "lobby" / "command_17.json",
        '{"criteria": {"use": {"trigger": "minecraft:player_interacted_with_entity", "conditions": {"entity": {"type": "minecraft:interaction", "nbt": "{Tags:[\\"mtg.panel_command_17\\"]}"}}}}, "rewards": {"function": "mtgame:lobby/click/command_17"}}',
    )
    write_lf(
        mtgame_fn / "lobby" / "click" / "command_17.mcfunction",
        "\n".join([
            "advancement revoke @s only mtgame:lobby/command_17",
            "playsound minecraft:ui.button.click player @s ~ ~ ~ 0.5 1.1",
            "function mtgame:editor/enter",
        ]),
    )

    # 9. Register trigger actions 17, 18, 19, 28, 29, 30, 31, 32, 33, 34 in `lobby/dispatch.mcfunction`
    disp_fp = mtgame_fn / "lobby" / "dispatch.mcfunction"
    d_lines = [
        l for l in disp_fp.read_text("utf-8").splitlines()
        if "mtgame:editor/" not in l
    ]
    editor_routes = [
        "execute if score @s mtg.action matches 15 run return run function mtgame:editor/enter",
        "execute if score @s mtg.action matches 17 run return run function mtgame:editor/enter",
        "execute if score @s mtg.action matches 18 run return run function mtgame:editor/tp_center",
        "execute if score @s mtg.action matches 19 run return run function mtgame:editor/tp_north",
        "execute if score @s mtg.action matches 28 run return run function mtgame:editor/tp_east",
        "execute if score @s mtg.action matches 29 run return run function mtgame:editor/mode_creative",
        "execute if score @s mtg.action matches 30 run return run function mtgame:editor/leave",
        "execute if score @s mtg.action matches 31 run return run function mtgame:editor/reset_prompt",
        "execute if score @s mtg.action matches 32 run return run function mtgame:editor/reset_confirm",
        "execute if score @s mtg.action matches 33 run return run function mtgame:editor/mode_spectator",
        "execute if score @s mtg.action matches 34 run return run function mtgame:editor/toggle_nv",
    ]
    # Remove old action 15 line so action 15 also routes to editor/enter cleanly
    d_lines = [l for l in d_lines if "matches 15 " not in l]
    ins_at = next(i for i, l in enumerate(d_lines) if "matches 16 " in l) + 1
    d_lines = d_lines[:ins_at] + editor_routes + d_lines[ins_at:]
    write_lf(disp_fp, "\n".join(d_lines))

    # 10. Write all `mtgame:editor/*` functions
    ed_dir = mtgame_fn / "editor"
    write_lf(
        ed_dir / "enter.mcfunction",
        "\n".join([
            "execute unless entity @s[tag=mtg.member] run function mtgame:lobby/enroll",
            "execute if entity @s[tag=mttut.watching] run function mttut:player/stop",
            'execute if score #phase mtg.match matches 1..2 run return run tellraw @s ["",{"text":"当前对局或单人测试进行中，请先退出或重置后再进入地图预览编辑。","color":"yellow"},{"text":" [退出单人测试]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.exit"}}]',
            'execute if score #phase mtg.match matches 3 if score #op mtg.match matches 1..2 run return run tellraw @s {"text":"矿井正在开局或复原中，请稍候。","color":"yellow"}',
            "execute at @s run function mtgame:marker/release",
            "tag @s remove mtg.play",
            "tag @s remove mtg.watch",
            "tag @s add mtg.editor",
            "team join mt_neutral @s",
            'execute if score #phase mtg.match matches 3 if score #op mtg.match matches 3 run return run tellraw @s {"text":"正在构建目标地图，完成后将自动把你传入赛场...","color":"aqua"}',
            "scoreboard players operation #next mt.maps = #choice mt.maps",
            "execute unless score #next mt.maps matches 1..16 run scoreboard players operation #next mt.maps = #active mt.maps",
            "execute unless score #next mt.maps matches 1..16 run scoreboard players set #next mt.maps 1",
            "execute if score #next mt.maps = #active mt.maps run scoreboard players set #apply_edits mtg.match 1",
            "execute if score #next mt.maps = #active mt.maps run return run function mtgame:editor/arrive",
            "scoreboard players set #op mtg.match 3",
            "function mtgame:arena/prepare",
            "function mtengine:request",
            'title @s actionbar {"text":"正在加载所选地图，请稍候...","color":"aqua"}',
            'tellraw @s {"text":"正在为你构建所选地图，几秒后将自动进入预览与编辑模式...","color":"aqua"}',
        ]),
    )

    write_lf(
        ed_dir / "on_built.mcfunction",
        "\n".join([
            "scoreboard players set #op mtg.match 0",
            "scoreboard players set #phase mtg.match 0",
            "scoreboard players set #apply_edits mtg.match 1",
            "function mtgame:arena/release",
            "execute as @a[tag=mtg.editor] run function mtgame:editor/arrive",
        ]),
    )

    write_lf(
        ed_dir / "arrive.mcfunction",
        "\n".join([
            "effect clear @s minecraft:saturation",
            "effect clear @s minecraft:weakness",
            "effect clear @s minecraft:slowness",
            "effect clear @s minecraft:blindness",
            "gamemode creative @s",
            "function mtgame:editor/tp_center",
            "playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 0.6 1.2",
            "function mtgame:editor/toolbar",
        ]),
    )

    toolbar_lines = []
    for mid, info in MAP_TELEPORTS.items():
        toolbar_lines.append(
            f'execute if score #active mt.maps matches {mid} run tellraw @s ["",{{"text":"▍ 地图预览与编辑 · ","color":"gold","bold":true}},{{"text":"{info["name"]}","color":"aqua","bold":true}},{{"text":"  创造模式下破坏或放置方块均自动持久保存","color":"gray","bold":false}}]'
        )
    toolbar_lines.extend([
        'tellraw @s ["",'
        '{"text":"[中央主厅] ","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 18"}},'
        '{"text":"[青队基地] ","color":"dark_aqua","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 19"}},'
        '{"text":"[橙队基地] ","color":"gold","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 28"}},'
        '{"text":"[创造模式] ","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 29"}},'
        '{"text":"[旁观穿墙] ","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 33"}},'
        '{"text":"[夜视开关] ","color":"light_purple","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 34"}}]',
        'tellraw @s ["",'
        '{"text":"[返回大厅] ","color":"white","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 30"}},'
        '{"text":"[清空本图手改方块] ","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 31"}},'
        '{"text":"  也可随时使用 F3+F4 切换任意游戏模式，或输入 /trigger mt.exit 回大厅","color":"dark_gray"}]',
    ])
    write_lf(ed_dir / "toolbar.mcfunction", "\n".join(toolbar_lines))

    for key in ("center", "north", "east"):
        tp_lines = ["execute unless entity @s[tag=mtg.editor] run tag @s add mtg.editor"]
        for mid, info in MAP_TELEPORTS.items():
            tp_lines.append(
                f"execute if score #active mt.maps matches {mid} in minecraft:overworld run tp @s {info[key]}"
            )
        write_lf(ed_dir / f"tp_{key}.mcfunction", "\n".join(tp_lines))

    write_lf(
        ed_dir / "mode_creative.mcfunction",
        "\n".join([
            "tag @s add mtg.editor",
            "gamemode creative @s",
            'title @s actionbar {"text":"已切换至创造模式，方块修改将自动保存","color":"green"}',
        ]),
    )

    write_lf(
        ed_dir / "mode_spectator.mcfunction",
        "\n".join([
            "tag @s add mtg.editor",
            "gamemode spectator @s",
            'title @s actionbar {"text":"已切换至旁观穿墙模式，输入 /trigger mt.menu 可唤出工具栏","color":"yellow"}',
        ]),
    )

    write_lf(
        ed_dir / "toggle_nv.mcfunction",
        "\n".join([
            "scoreboard players set #has_nv mtg.match 0",
            'execute if data entity @s active_effects[{id:"minecraft:night_vision"}] run scoreboard players set #has_nv mtg.match 1',
            "execute if score #has_nv mtg.match matches 1 run effect clear @s minecraft:night_vision",
            'execute if score #has_nv mtg.match matches 1 run title @s actionbar {"text":"已关闭夜视，恢复真实光照预览","color":"gray"}',
            "execute if score #has_nv mtg.match matches 0 run effect give @s minecraft:night_vision infinite 0 true",
            'execute if score #has_nv mtg.match matches 0 run title @s actionbar {"text":"已开启夜视辅助照明","color":"light_purple"}',
        ]),
    )

    write_lf(
        ed_dir / "leave.mcfunction",
        "\n".join([
            "tag @s remove mtg.editor",
            "effect clear @s minecraft:night_vision",
            "function mtgame:lobby/return",
            'title @s actionbar {"text":"已退出地图编辑并返回大厅","color":"aqua"}',
            "function mtgame:lobby/menu",
        ]),
    )

    write_lf(
        ed_dir / "reset_prompt.mcfunction",
        'tellraw @s ["",{"text":"确定要清空当前地图的所有手改方块并恢复初始状态吗？ ","color":"yellow"},'
        '{"text":"[确认恢复原图]","color":"red","bold":true,"clickEvent":{"action":"run_command","value":"/trigger mt.menu set 32"}}]',
    )

    write_lf(
        ed_dir / "reset_confirm.mcfunction",
        "\n".join([
            'execute unless score #phase mtg.match matches 0 run return run tellraw @s {"text":"请在对局空闲时执行恢复原图。","color":"red"}',
            "tag @s add mtg.editor",
            "scoreboard players set #clear_edits mtg.match 1",
            "scoreboard players operation #next mt.maps = #active mt.maps",
            "scoreboard players set #op mtg.match 3",
            "function mtgame:arena/prepare",
            "function mtengine:request",
            'tellraw @s {"text":"已清除手改方块记录，正在重新构建初始地图...","color":"green"}',
        ]),
    )


# ==============================================================================
# PART 2: 60-SECOND MULTI-SCENE STORY TUTORIAL (`minetide_tutorial` / `mttut`)
# ==============================================================================
# Multi-Scene Studio Architecture (Overworld, Y: 139..149, Z: 18..39):
#   - Set 1 (`X: 192..224`): Central Rich Ore Vein Wall & Hunter Overlook Ledge (Shot 1: t=0..385)
#   - Set 2 (`X: 250..292`): Glass-Divided Dual-Lane Interlocked Gate Switchyard (Shot 2: t=386..579, Shot 3: t=580..795)
#   - Set 3 (`X: 300..332`): Cyan Team Base — Deposit Pad, Blacksmith, Merchant & Launch Arch (Shot 4: t=796..1200)
# Totally disjoint from Arena (-32..159, Y:32..126) and Lobby (29..51, Y:139..149, Z:13..35).

HARD_CUT_TICKS: tuple[int, ...] = (386, 580, 796)

ORANGE_RGB = 16351261
CYAN_RGB = 1426124

ORANGE_MINER_ARMOR = (
    f'[{{id:"minecraft:leather_boots",count:1,components:{{"minecraft:dyed_color":{{rgb:{ORANGE_RGB}}}}}}},'
    f'{{id:"minecraft:leather_leggings",count:1,components:{{"minecraft:dyed_color":{{rgb:{ORANGE_RGB}}}}}}},'
    f'{{id:"minecraft:leather_chestplate",count:1,components:{{"minecraft:dyed_color":{{rgb:{ORANGE_RGB}}}}}}},'
    f'{{id:"minecraft:leather_helmet",count:1,components:{{"minecraft:dyed_color":{{rgb:{ORANGE_RGB}}}}}}}]'
)

ORANGE_PURSUER_ARMOR = (
    f'[{{id:"minecraft:iron_boots",count:1}},'
    f'{{id:"minecraft:leather_leggings",count:1,components:{{"minecraft:dyed_color":{{rgb:{ORANGE_RGB}}}}}}},'
    f'{{id:"minecraft:leather_chestplate",count:1,components:{{"minecraft:dyed_color":{{rgb:{ORANGE_RGB}}}}}}},'
    f'{{id:"minecraft:iron_helmet",count:1}}]'
)

CYAN_HERO_ARMOR = (
    f'[{{id:"minecraft:iron_boots",count:1}},'
    f'{{id:"minecraft:leather_leggings",count:1,components:{{"minecraft:dyed_color":{{rgb:{CYAN_RGB}}}}}}},'
    f'{{id:"minecraft:leather_chestplate",count:1,components:{{"minecraft:dyed_color":{{rgb:{CYAN_RGB}}}}}}},'
    f'{{id:"minecraft:iron_helmet",count:1}}]'
)


def _angle_from_to(cx: float, cy: float, cz: float, tx: float, ty: float, tz: float) -> tuple[float, float]:
    dx = tx - cx
    dy = ty - cy
    dz = tz - cz
    horiz = math.hypot(dx, dz)
    yaw = math.degrees(math.atan2(-dx, dz))
    pitch = math.degrees(math.atan2(-dy, max(1e-6, horiz)))
    return yaw, pitch


def _eval_c1_hermite_shot(
    waypoints: list[tuple[int, float, float, float, float, float, float]],
) -> dict[int, tuple[float, float, float, float, float]]:
    """
    Evaluates a true time-parameterized C1 cubic Hermite spline across a single continuous camera shot.
    Zero velocity drops at interior waypoints (eliminating stop-and-go twitching), zero chord overshoot,
    and continuous yaw unwrapping across +-180 deg.
    """
    n = len(waypoints)
    assert n >= 2
    ts = [float(w[0]) for w in waypoints]
    cols = [[float(w[c]) for w in waypoints] for c in range(1, 7)]

    # Compute time-weighted C1 tangents (0 at shot start/end for gentle ease-in/ease-out, non-zero smooth flow inside)
    tangents: list[list[float]] = []
    for vals in cols:
        secants = [
            (vals[i + 1] - vals[i]) / max(1.0, ts[i + 1] - ts[i])
            for i in range(n - 1)
        ]
        m = [0.0] * n
        m[0] = 0.0
        m[-1] = 0.0
        for i in range(1, n - 1):
            dt_prev = max(1.0, ts[i] - ts[i - 1])
            dt_next = max(1.0, ts[i + 1] - ts[i])
            s_prev = secants[i - 1]
            s_next = secants[i]
            if s_prev * s_next <= 0.0:
                m[i] = 0.0
            else:
                # Fritsch-Carlson monotone harmonic tangent prevents any overshoot or whip-back
                w1 = 2.0 * dt_next + dt_prev
                w2 = dt_next + 2.0 * dt_prev
                m[i] = (w1 + w2) / (w1 / s_prev + w2 / s_next)
        tangents.append(m)

    t_start = waypoints[0][0]
    t_end = waypoints[-1][0]
    out: dict[int, tuple[float, float, float, float, float]] = {}
    prev_yaw: float | None = None

    seg = 0
    for tick in range(t_start, t_end + 1):
        while seg < n - 2 and tick > waypoints[seg + 1][0]:
            seg += 1
        t0 = ts[seg]
        t1 = ts[seg + 1]
        dt = max(1.0, t1 - t0)
        u = max(0.0, min(1.0, (tick - t0) / dt))
        u2 = u * u
        u3 = u2 * u
        h00 = 2.0 * u3 - 3.0 * u2 + 1.0
        h10 = u3 - 2.0 * u2 + u
        h01 = -2.0 * u3 + 3.0 * u2
        h11 = u3 - u2

        interp_vals = []
        for c_idx in range(6):
            p0 = cols[c_idx][seg]
            p1 = cols[c_idx][seg + 1]
            m0 = tangents[c_idx][seg]
            m1 = tangents[c_idx][seg + 1]
            interp_vals.append(h00 * p0 + h10 * dt * m0 + h01 * p1 + h11 * dt * m1)

        cx, cy, cz, lx, ly, lz = interp_vals
        yaw, pitch = _angle_from_to(cx, cy + 1.62, cz, lx, ly - 0.18, lz)
        if prev_yaw is not None:
            while yaw - prev_yaw > 180.0:
                yaw -= 360.0
            while yaw - prev_yaw < -180.0:
                yaw += 360.0
        prev_yaw = yaw
        out[tick] = (cx, cy, cz, yaw, pitch)
    return out


def _audit_camera_smoothness(cam_frames: list[tuple[float, float, float, float, float]]) -> float:
    """Asserts zero angular whip-pans or acceleration spikes on every non-cut frame."""
    cut_set = set(HARD_CUT_TICKS)
    max_step = 0.0
    prev_step: float | None = None
    for t in range(1, len(cam_frames)):
        if t in cut_set:
            prev_step = None
            continue
        x0, y0, z0, yaw0, pitch0 = cam_frames[t - 1]
        x1, y1, z1, yaw1, pitch1 = cam_frames[t]
        pos_step = math.sqrt((x1 - x0) ** 2 + (y1 - y0) ** 2 + (z1 - z0) ** 2)
        dyaw = abs(yaw1 - yaw0)
        dpitch = abs(pitch1 - pitch0)
        ang_step = math.hypot(dyaw, dpitch)
        assert pos_step < 0.35, f"Camera position jump at t={t}: {pos_step:.4f} blocks/tick"
        assert ang_step < 1.35, f"Camera angular whip at t={t}: {ang_step:.4f} deg/tick"
        if prev_step is not None and (t - 1) not in cut_set:
            jerk = abs(ang_step - prev_step)
            assert jerk < 0.25, f"Camera angular twitch/jerk at t={t}: {jerk:.4f} deg/tick^2"
        prev_step = ang_step
        if ang_step > max_step:
            max_step = ang_step
    return max_step


def _build_stage_commands() -> list[str]:
    """
    Generates 3 fully enclosed, architecturally complete underground studio sets:
      - Set 1 (`X: 190..234, Y: 139..148, Z: 14..38`): Central Ore Vein Hall, Iron-Barred Upper Catwalk & West Stairs
      - Set 2 (`X: 246..296, Y: 139..147, Z: 16..38`): 100%-Sealed Unbypassable Dual-Lane Glass Switchyard
      - Set 3 (`X: 298..351, Y: 136..147, Z: 20..36`): Enclosed Cyan Base & 22-Block Open Descending Outbound Mine Shaft
    """
    cmds = [
        # Clear inter-set gaps so no legacy blocks remain
        "fill 235 138 14 245 149 40 minecraft:air",

        # ======================================================================
        # SET 1: CENTRAL ORE VEIN HALL & IRON-BARRED CATWALK (`X: 190..234, Z: 14..38`)
        # ======================================================================
        "fill 190 139 19 234 148 38 minecraft:deepslate_tiles",
        "fill 191 140 20 216 146 36 minecraft:air",
        "fill 191 139 20 216 139 36 minecraft:deepslate_bricks",
        "fill 191 147 20 216 147 36 minecraft:waxed_copper_grate",
        "fill 191 148 20 216 148 36 minecraft:polished_tuff",
    ]
    for rx in range(193, 216, 4):
        cmds.extend([
            f"fill {rx} 148 21 {rx} 148 35 minecraft:ochre_froglight",
        ])

    cmds.extend([
        # Continuous Solid North Masonry Wall at Z=20 (X=191..216) with flush pilasters
        "fill 191 140 20 216 146 20 minecraft:tuff_bricks",
        "fill 191 140 20 216 140 20 minecraft:deepslate_bricks",
        "fill 191 145 20 216 146 20 minecraft:deepslate_bricks",
    ])
    for px in (193, 197, 201, 205, 209, 212, 216):
        cmds.append(f"fill {px} 140 20 {px} 146 20 minecraft:polished_deepslate")

    cmds.extend([
        # Enclosed North-East Flank Ambush Tunnel through Z=20 at X=213..215, Z=14..20 (curves West at Z=15..16)
        "fill 211 139 14 216 145 19 minecraft:deepslate_tiles",
        "fill 213 140 15 215 143 20 minecraft:air",
        "fill 212 140 15 212 143 16 minecraft:air",
        "fill 212 139 15 215 139 20 minecraft:deepslate_bricks",
        "setblock 214 143 17 minecraft:lantern[hanging=true]",

        # Richly Detailed West Sculk Cavern & Warden Shrine (X=191..197, Z=21..35)
        "fill 191 140 21 192 146 35 minecraft:deepslate",
        "fill 191 140 21 193 146 22 minecraft:tuff_bricks",
        "fill 191 140 33 197 146 36 minecraft:deepslate",
        "fill 193 145 23 193 146 32 minecraft:chiseled_deepslate",
        "fill 194 140 26 197 140 30 minecraft:polished_blackstone_bricks",
        "fill 193 140 27 193 143 29 minecraft:sculk",
        "setblock 195 141 26 minecraft:soul_lantern",
        "setblock 195 141 30 minecraft:soul_lantern",
        "setblock 196 140 28 minecraft:chiseled_deepslate",
        "setblock 194 142 28 minecraft:sculk_catalyst",

        # South Rock Vein Cliff (`X=202..216, Z=31..36`) + Protruding Emerald Buttress (`X=209..212, Z=30..34`)
        "fill 202 140 31 216 142 36 minecraft:deepslate",
        "fill 202 140 31 208 142 31 minecraft:tuff",
        "setblock 202 140 31 minecraft:cobbled_deepslate",
        "setblock 204 142 31 minecraft:cobbled_deepslate",
        "setblock 207 140 31 minecraft:cobbled_deepslate",
        "fill 209 140 30 212 142 34 minecraft:deepslate",
        "setblock 209 140 30 minecraft:cobbled_deepslate",
        "setblock 209 142 30 minecraft:tuff",
        "setblock 210 141 30 minecraft:cobbled_deepslate",
        "setblock 211 142 30 minecraft:deepslate_emerald_ore",

        # Chest-High Embedded Interactive Ores (4..5 solid rock neighbors each, 0 bare floor ores!):
        #   - Iron (203, 141, 31): 5/6 solid faces
        #   - Gold (206, 141, 31): 5/6 solid faces
        #   - Emerald (209, 141, 30): 4/6 solid faces
        "setblock 203 141 31 minecraft:deepslate_iron_ore",
        "setblock 206 141 31 minecraft:deepslate_gold_ore",
        "setblock 209 141 30 minecraft:deepslate_emerald_ore",

        # IRON-BARRED UPPER CATWALK (`Y=143..146, X=202..216, Z=31..34`) + WEST DESCENT STAIRCASE (`X=198..201`)
        # Floor-to-ceiling iron_bars cage at Z=31 physically blocks jumping straight down, forcing Pursuer
        # to sprint down the visible West stone staircase (`X=201->199`) to rescue his teammate!
        "fill 202 143 31 216 146 31 minecraft:iron_bars",
        "fill 202 146 31 216 146 31 minecraft:polished_deepslate",
        "fill 202 143 31 202 145 31 minecraft:polished_deepslate_wall",
        "fill 208 143 31 208 145 31 minecraft:polished_deepslate_wall",
        "fill 214 143 31 214 145 31 minecraft:polished_deepslate_wall",
        "fill 198 143 35 216 146 36 minecraft:deepslate",
        "fill 202 143 35 214 145 35 minecraft:tuff",
        "setblock 204 144 35 minecraft:deepslate_copper_ore",
        "setblock 207 145 35 minecraft:deepslate_iron_ore",
        "setblock 211 144 35 minecraft:deepslate_gold_ore",
        "setblock 205 146 33 minecraft:lantern[hanging=true]",
        "setblock 211 146 33 minecraft:lantern[hanging=true]",

        # West Stairwell (`X=198..201, Z=31..34`) descending Y=143 -> 140 & opening North onto Hall floor at X=199
        "fill 198 140 31 201 146 34 minecraft:deepslate_bricks",
        "fill 199 140 32 201 145 33 minecraft:air",
        "fill 201 140 32 201 141 33 minecraft:deepslate_bricks",
        "fill 201 142 32 201 142 33 minecraft:deepslate_tile_stairs[facing=east]",
        "setblock 200 140 32 minecraft:deepslate_bricks",
        "setblock 200 140 33 minecraft:deepslate_bricks",
        "fill 200 141 32 200 141 33 minecraft:deepslate_tile_stairs[facing=east]",
        "fill 199 140 32 199 140 33 minecraft:deepslate_tile_stairs[facing=east]",
        "fill 199 140 31 199 143 31 minecraft:air",
        "setblock 199 143 31 minecraft:chiseled_tuff_bricks",
        "setblock 200 145 32 minecraft:lantern[hanging=true]",

        # East Bulkhead Wall (`X=217`) & 16-Block Deep Dogleg Escape Tunnel (`X=217..232, Z=26..29`)
        "fill 217 140 20 233 146 37 minecraft:tuff_bricks",
        "fill 217 140 26 231 143 29 minecraft:air",
        "fill 229 140 30 231 143 35 minecraft:air",
        "fill 217 139 26 231 139 35 minecraft:deepslate_bricks",
        "fill 217 144 26 217 146 29 minecraft:chiseled_tuff_bricks",
        "fill 200 140 28 230 140 28 minecraft:rail[shape=east_west]",
    ])
    for tx in (221, 225, 229):
        cmds.extend([
            f"fill {tx} 140 25 {tx} 143 25 minecraft:polished_deepslate",
            f"fill {tx} 140 30 {tx} 143 30 minecraft:polished_deepslate",
            f"fill {tx} 143 26 {tx} 143 29 minecraft:deepslate_tile_slab[type=top]",
            f"setblock {tx} 143 27 minecraft:lantern[hanging=true]",
        ])

    # ==========================================================================
    # SET 2: 100%-SEALED DUAL-LANE GLASS SWITCHYARD (`X: 246..296, Z: 16..38`)
    # ==========================================================================
    cmds.extend([
        "fill 246 139 16 296 147 38 minecraft:deepslate_tiles",
        # Carve ONLY the 4-wide North Lane (Z=26..29) and 4-wide South Lane (Z=31..34) — continuous solid walls at Z=25 & Z=35!
        "fill 248 140 26 293 145 29 minecraft:air",
        "fill 248 140 31 293 145 34 minecraft:air",
        "fill 248 139 26 293 139 29 minecraft:deepslate_bricks",
        "fill 248 139 31 293 139 34 minecraft:polished_andesite",
        # Dogleg tunnel bends at West (X=248..250) & East (X=291..293) ends so corridors never show flat box ends
        "fill 248 140 21 250 144 25 minecraft:air",
        "fill 291 140 21 293 144 25 minecraft:air",
        "fill 248 140 35 250 144 36 minecraft:air",
        "fill 289 140 35 292 143 36 minecraft:air",
        "fill 288 139 32 292 139 36 minecraft:orange_concrete",
        "setblock 291 143 35 minecraft:ochre_froglight",

        # Continuous Solid North Wall (`Z=25, X=251..290`) & Solid South Wall (`Z=35, X=251..288`)
        "fill 251 140 25 290 146 25 minecraft:tuff_bricks",
        "fill 251 140 35 288 146 35 minecraft:tuff_bricks",
        # Ceiling copper grate & froglights above both lanes
        "fill 250 146 26 291 146 29 minecraft:waxed_copper_grate",
        "fill 250 146 31 291 146 34 minecraft:waxed_copper_grate",
    ])
    for rx in range(252, 290, 4):
        cmds.extend([
            f"fill {rx} 147 26 {rx} 147 34 minecraft:ochre_froglight",
            f"fill {rx} 140 25 {rx} 145 25 minecraft:polished_deepslate",
            f"fill {rx} 140 35 {rx} 145 35 minecraft:polished_deepslate",
        ])

    cmds.extend([
        # Monster Tide Side Branch Tunnel (`X=269..271, Z=17..25`, curving West at Z=17..19) — West of Gate A (X=276)!
        "fill 269 140 18 271 143 25 minecraft:air",
        "fill 264 140 17 268 143 19 minecraft:air",
        "fill 264 139 17 271 139 25 minecraft:chiseled_deepslate",
        "fill 268 140 20 268 145 25 minecraft:polished_deepslate",
        "fill 272 140 20 272 145 25 minecraft:polished_deepslate",
        "setblock 268 143 25 minecraft:redstone_lamp",
        "setblock 272 143 25 minecraft:redstone_lamp",

        # 1-BLOCK PURE TRANSPARENT GLASS CENTER PARTITION AT Z=30 (`X=248..293`)
        # Seals North Lane from South Lane floor-to-ceiling (Y=140..143 pure glass, Y=144..146 structural beam)!
        "fill 248 140 30 293 146 30 minecraft:polished_tuff",
        "fill 252 140 30 288 143 30 minecraft:glass",

        # UNBYPASSABLE GATE A (`X=276, Z=26..29`) — Sealed wall-to-glass (`Z=25..30`) and floor-to-ceiling (`Y=140..146`)!
        "fill 276 140 25 276 146 25 minecraft:chiseled_tuff_bricks",
        "fill 276 143 26 276 145 29 minecraft:chiseled_copper",
        "fill 276 146 26 276 146 29 minecraft:deepslate_tiles",
        # Flush North-wall outer Lodestone panel at (274, 141, 25) + inner Lodestone panel at (278, 141, 25) (NO physical lever block — gate lever is a handheld item!)
        "setblock 274 141 25 minecraft:lodestone",
        "setblock 274 142 25 minecraft:waxed_copper_bulb[lit=true]",
        "setblock 278 141 25 minecraft:lodestone",
        "setblock 278 142 25 minecraft:waxed_copper_bulb[lit=true]",

        # UNBYPASSABLE LINKED GATE B (`X=276, Z=31..34`) — Sealed glass-to-wall (`Z=30..35`) and floor-to-ceiling (`Y=140..146`)!
        "fill 276 140 35 276 146 35 minecraft:chiseled_tuff_bricks",
        "fill 276 143 31 276 145 34 minecraft:waxed_oxidized_cut_copper",
        "fill 276 146 31 276 146 34 minecraft:deepslate_tiles",
        # Flush South-wall manual Lodestone switch panel at (278, 141, 35)
        "setblock 278 141 35 minecraft:lodestone",
        "setblock 278 142 35 minecraft:waxed_copper_bulb[lit=false]",

        # Overhead Interlock Conduit bridging Gate A & Gate B across Z=29..31 at X=276, Y=144
        "setblock 276 144 29 minecraft:waxed_copper_bulb[lit=true]",
        "setblock 276 144 30 minecraft:waxed_copper_bulb[lit=true]",
        "setblock 276 144 31 minecraft:waxed_copper_bulb[lit=false]",
        "fill 249 140 28 292 140 28 minecraft:rail[shape=east_west]",

        # ======================================================================
        # SET 3: ENCLOSED CYAN BASE & 22-BLOCK OPEN OUTBOUND MINE SHAFT (`X: 298..351`)
        # ======================================================================
        "fill 298 136 20 351 147 36 minecraft:deepslate_tiles",
        # Enclosed Cyan Base Main Hall (`X=304..327, Z=22..33, Y=140..145`) surrounded by 4 solid walls!
        "fill 304 140 22 327 145 33 minecraft:air",
        "fill 304 139 22 327 139 33 minecraft:polished_tuff",
        "fill 304 146 22 327 146 33 minecraft:waxed_copper_grate",
        # Solid North (`Z=21`), South (`Z=34`), West (`X=303`), and East (`X=328`) Base Walls
        "fill 303 140 21 328 146 21 minecraft:tuff_bricks",
        "fill 303 140 34 328 146 34 minecraft:tuff_bricks",
        "fill 303 140 21 303 146 34 minecraft:tuff_bricks",
        "fill 328 140 21 328 146 34 minecraft:tuff_bricks",
    ])
    for rx in (306, 311, 316, 321, 326):
        cmds.extend([
            f"fill {rx} 147 22 {rx} 147 33 minecraft:verdant_froglight",
            f"fill {rx} 140 21 {rx} 145 21 minecraft:polished_deepslate",
            f"fill {rx} 140 34 {rx} 145 34 minecraft:polished_deepslate",
            f"fill {rx} 145 22 {rx} 145 33 minecraft:deepslate_tile_slab[type=top]",
        ])

    cmds.extend([
        # Cyan Team Base Architectural Trim & Props
        "fill 304 139 22 327 139 22 minecraft:cyan_terracotta",
        "fill 304 139 33 327 139 33 minecraft:cyan_terracotta",
        "fill 304 144 21 327 144 21 minecraft:verdant_froglight",
        "fill 304 144 34 327 144 34 minecraft:verdant_froglight",

        # Incoming West Mine Tunnel (`X=299..303, Z=25..29, Y=140..143`, bending North at X=299..300)
        "fill 299 140 25 303 143 29 minecraft:air",
        "fill 299 140 22 300 143 24 minecraft:air",
        "fill 299 139 22 303 139 29 minecraft:deepslate_bricks",
        "fill 303 140 24 303 144 24 minecraft:chiseled_tuff_bricks",
        "fill 303 140 30 303 144 30 minecraft:chiseled_tuff_bricks",
        "fill 303 144 25 303 144 29 minecraft:chiseled_copper",
        "fill 299 140 27 305 140 27 minecraft:rail[shape=east_west]",

        # Station 1 (West): Cyan Deposit Pad at (307..309, 139, 26..28)
        "fill 307 139 26 309 139 28 minecraft:cyan_concrete",
        "setblock 308 139 27 minecraft:cyan_glazed_terracotta",
        "setblock 308 138 27 minecraft:sea_lantern",

        # Station 2 (Center-North): Blacksmith Forge Alcove with Chimney & Tool Rack (`X=313..318, Z=22..23`)
        "setblock 313 140 22 minecraft:polished_blackstone_bricks",
        "setblock 313 141 22 minecraft:grindstone[face=floor,facing=south]",
        "setblock 314 140 23 minecraft:anvil[facing=south]",
        "setblock 316 140 22 minecraft:smithing_table",
        "setblock 317 140 22 minecraft:blast_furnace[facing=south,lit=true]",
        "fill 317 141 22 317 145 22 minecraft:polished_blackstone_wall",
        "setblock 318 140 22 minecraft:cauldron",

        # Station 3 (East-North): Supply Merchant Market Stall with Canopy (`X=320..325, Z=22..23`)
        "setblock 320 140 22 minecraft:barrel[facing=up]",
        "setblock 320 141 22 minecraft:barrel[facing=south]",
        "setblock 321 140 22 minecraft:barrel[facing=up]",
        "setblock 323 140 22 minecraft:chest[facing=south]",
        "setblock 324 140 22 minecraft:emerald_block",
        "setblock 325 140 22 minecraft:barrel[facing=up]",
        "setblock 320 141 23 minecraft:dark_oak_fence",
        "setblock 320 142 23 minecraft:dark_oak_fence",
        "setblock 325 141 23 minecraft:dark_oak_fence",
        "setblock 325 142 23 minecraft:dark_oak_fence",
        "fill 320 143 22 325 143 23 minecraft:spruce_slab[type=bottom]",
        "setblock 322 143 23 minecraft:lantern[hanging=false]",

        # Station 4 (East): REAL 22-BLOCK OPEN DESCENDING OUTBOUND MINE SHAFT (`X=328..349, Z=25..29`)
        # Zero blocking glass wall — wide-open archway leading down a fast-out blue-ice ramp around a South bend!
        "fill 328 140 24 328 144 24 minecraft:chiseled_tuff_bricks",
        "fill 328 140 30 328 144 30 minecraft:chiseled_tuff_bricks",
        "fill 328 144 25 328 145 29 minecraft:chiseled_copper",
        "fill 326 139 26 327 139 28 minecraft:cyan_concrete",

        # Upper Launch Segment (`X=328..335, Y=140..143` open air, `Y=139` floor with blue_ice center strip)
        "fill 328 140 25 335 143 29 minecraft:air",
        "fill 328 139 25 335 139 29 minecraft:deepslate_bricks",
        "fill 328 139 26 335 139 28 minecraft:blue_ice",
        "fill 329 140 24 348 144 24 minecraft:deepslate",
        "fill 329 140 30 343 144 30 minecraft:deepslate",

        # Middle Descent Segment (`X=336..340, Y=139..142` open air, `Y=138` stepped mine floor)
        "fill 336 139 25 340 142 29 minecraft:air",
        "fill 336 138 25 340 138 29 minecraft:deepslate_bricks",
        "fill 336 138 26 340 138 28 minecraft:blue_ice",
        "fill 336 139 25 336 139 29 minecraft:deepslate_brick_slab[type=bottom]",

        # Lower Shaft & South Dogleg Bend (`X=341..348, Y=138..141` open air, `Y=137` floor, curving South `Z=25..34`)
        "fill 341 138 25 348 141 29 minecraft:air",
        "fill 344 138 30 348 141 34 minecraft:air",
        "fill 341 137 25 348 137 34 minecraft:deepslate_bricks",
        "fill 341 138 25 341 138 29 minecraft:deepslate_brick_slab[type=bottom]",
        # Support ribs, hanging lanterns & embedded decorative ores down the outbound mine tunnel
        "fill 332 140 25 332 143 25 minecraft:polished_deepslate_wall",
        "fill 332 140 29 332 143 29 minecraft:polished_deepslate_wall",
        "setblock 332 143 27 minecraft:lantern[hanging=true]",
        "fill 337 139 25 337 142 25 minecraft:polished_deepslate_wall",
        "fill 337 139 29 337 142 29 minecraft:polished_deepslate_wall",
        "setblock 337 142 27 minecraft:lantern[hanging=true]",
        "fill 342 138 25 342 141 25 minecraft:polished_deepslate_wall",
        "fill 342 138 29 342 141 29 minecraft:polished_deepslate_wall",
        "setblock 342 141 27 minecraft:lantern[hanging=true]",
        "setblock 346 141 28 minecraft:lantern[hanging=true]",
        "setblock 334 141 24 minecraft:deepslate_iron_ore",
        "setblock 339 140 30 minecraft:deepslate_copper_ore",
        "setblock 343 139 24 minecraft:deepslate_gold_ore",
    ])
    return cmds


def _build_stage_reset_commands(cam_uuid: str, cam_ia: str) -> list[str]:
    """Resets embedded ores, interlocked gates, nameless uniformed actors, and camera rig at t=0."""
    cmds = [
        # Clean all dynamic tutorial actors & dropped items across all 3 studio sets (X: 188..354)
        "kill @e[tag=mttut.actor]",
        "kill @e[type=minecraft:item,x=188,y=135,z=13,dx=166,dy=16,dz=28]",

        # Restore embedded chest-high ores in Set 1's South Rock Vein Wall
        "setblock 203 141 31 minecraft:deepslate_iron_ore",
        "setblock 206 141 31 minecraft:deepslate_gold_ore",
        "setblock 209 141 30 minecraft:deepslate_emerald_ore",

        # Reset Set 2 Unbypassable Interlocked Gates:
        #   - Gate A (North Lane X=276, Z=26..29) initially OPEN (`air`)
        #   - Gate B (South Lane X=276, Z=31..34) initially CLOSED (`iron_bars`)
        "fill 276 140 26 276 142 29 minecraft:air",
        "fill 276 140 31 276 142 34 minecraft:iron_bars",
        "setblock 274 142 25 minecraft:waxed_copper_bulb[lit=true]",
        "setblock 278 142 25 minecraft:waxed_copper_bulb[lit=true]",
        "setblock 276 144 29 minecraft:waxed_copper_bulb[lit=true]",
        "setblock 276 144 30 minecraft:waxed_copper_bulb[lit=true]",
        "setblock 276 144 31 minecraft:waxed_copper_bulb[lit=false]",
        "setblock 278 142 35 minecraft:waxed_copper_bulb[lit=false]",

        # Ensure invisible Camera Rig ItemDisplay (`teleport_duration: 2` for silky tracking) exists
        f"execute as {cam_uuid} if entity @s[type=!minecraft:item_display] run kill @s",
        f'execute unless entity {cam_uuid} run summon minecraft:item_display 196.6 143.02 22.0 {{UUID:{cam_ia},Tags:["mttut.cam"],Invulnerable:1b,teleport_duration:2}}',
        f"data modify entity {cam_uuid} teleport_duration set value 2",

        # Summon Set 1 Nameless Entities (NO CustomName / CustomNameVisible anywhere — uniforms show teams!):
        # 1. Central Warden Sentinel on West Shrine
        'summon minecraft:warden 195.8 141.0 28.5 {Tags:["mttut.actor","mttut.warden"],NoAI:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,Rotation:[-90f,0f]}',
        # 2. Orange Miner (full 4-piece orange leather uniform) ready at Iron Vein (203, 141, 31)
        f'summon minecraft:armor_stand 203.0 140.0 29.6 {{Tags:["mttut.actor","mttut.orange_miner"],NoGravity:1b,Invulnerable:1b,ShowArms:1b,NoBasePlate:1b,Rotation:[0f,0f],HandItems:[{{id:"minecraft:iron_pickaxe",count:1}},{{}}],ArmorItems:{ORANGE_MINER_ARMOR},Pose:{{RightArm:[-40f,0f,8f],LeftArm:[-10f,0f,-10f]}}}}',
        # 3. Pre-established Orange Teammate patrolling behind the Y=143.0 Iron-Barred Upper Catwalk!
        f'summon minecraft:armor_stand 204.5 143.0 32.5 {{Tags:["mttut.actor","mttut.s1_pursuer"],NoGravity:1b,Invulnerable:1b,ShowArms:1b,NoBasePlate:1b,Rotation:[15f,12f],HandItems:[{{id:"minecraft:iron_axe",count:1}},{{}}],ArmorItems:{ORANGE_PURSUER_ARMOR},Pose:{{Head:[12f,0f,0f],RightArm:[-25f,0f,10f],LeftArm:[-12f,0f,-8f]}}}}',

        # Summon Set 3 Nameless Base Villagers (aligned along North station wall Z=22.5 facing South):
        'summon minecraft:villager 315.5 140.0 22.5 {Tags:["mttut.actor","mttut.smith"],NoAI:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,Rotation:[0f,0f],VillagerData:{"type":"minecraft:plains","profession":"minecraft:weaponsmith","level":5}}',
        'summon minecraft:villager 322.5 140.0 22.5 {Tags:["mttut.actor","mttut.merchant"],NoAI:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,Rotation:[0f,0f],VillagerData:{"type":"minecraft:plains","profession":"minecraft:armorer","level":5}}',
    ]
    return cmds


def deploy_animated_tutorial() -> None:
    if TUT_DP.exists():
        shutil.rmtree(TUT_DP)

    write_lf(
        TUT_DP / "pack.mcmeta",
        json.dumps(
            {"pack": {"pack_format": 61, "description": "MineTide 60s Multi-Scene Story Animated Tutorial"}},
            ensure_ascii=False,
            indent=2,
        ),
    )
    write_lf(TUT_DATA / "minecraft" / "tags" / "function" / "load.json", '{"values":["mttut:load"]}')
    write_lf(TUT_DATA / "minecraft" / "tags" / "function" / "tick.json", '{"values":["mttut:tick"]}')

    # 1.21.4 Native Sneak Input Predicate (works even in Spectator mode!)
    write_lf(
        TUT_DATA / "mttut" / "predicate" / "is_sneaking.json",
        json.dumps(
            {
                "condition": "minecraft:entity_properties",
                "entity": "this",
                "predicate": {
                    "type_specific": {
                        "type": "minecraft:player",
                        "input": {"sneak": True},
                    }
                },
            },
            separators=(",", ":"),
        ),
    )

    cam_uuid, cam_ia = det_uuid("tutorial_camera_rig")
    fn_dir = TUT_DATA / "mttut" / "function"

    # Forceload all 3 studio sets + surrounding buffer chunks (X: 176..352, Z: 0..48)
    forceload_cmds = [
        f"forceload add {cx} {cz}"
        for cx in range(176, 368, 16)
        for cz in (0, 16, 32, 48)
    ]

    write_lf(
        fn_dir / "load.mcfunction",
        "\n".join([
            "scoreboard objectives add mttut.s dummy",
            "scoreboard objectives add mttut.sneak dummy",
            "scoreboard players set #t mttut.s -1",
            "scoreboard players set #active mttut.s 0",
            "scoreboard players set #built mttut.s 0",
            "scoreboard players set #panels mtg.match 0",
            "kill 00d4714c-be53-57e3-81ba-26178cc3dc3a",
            "kill @e[tag=mtwall.v5]",
            "execute in minecraft:overworld if loaded 46 139 33 run fill 45 139 33 47 139 33 minecraft:spruce_planks",
            "execute in minecraft:overworld if loaded 46 140 34 run setblock 46 140 34 minecraft:chiseled_tuff_bricks",
            "execute in minecraft:overworld if loaded 46 141 34 run setblock 46 141 34 minecraft:polished_blackstone_button[face=floor,facing=north]",
            *forceload_cmds,
        ]),
    )

    write_lf(fn_dir / "stage" / "build.mcfunction", "\n".join([
        *_build_stage_commands(),
        "scoreboard players set #built mttut.s 1",
    ]))
    write_lf(fn_dir / "stage" / "reset.mcfunction", "\n".join(_build_stage_reset_commands(cam_uuid, cam_ia)))

    # Forced Spectator Camera Re-Latch (`spectate` -> `spectate <cam_uuid> @s`):
    # Bypasses Paper/Vanilla `ServerPlayer.setCamera` early-return (`if (oldCam == this.camera) return;`)
    # when `ClientboundSetCameraPacket` arrived on tick 0 before `ClientboundAddEntityPacket(cam)` across chunks,
    # guaranteeing 100% locked camera view & ZERO WASD movement on the client!
    write_lf(
        fn_dir / "player" / "relatch.mcfunction",
        "\n".join([
            "gamemode spectator @s",
            "spectate",
            f"execute in minecraft:overworld run tp @s {cam_uuid}",
            f"spectate {cam_uuid} @s",
        ]),
    )

    # Player entry, exit & tick management
    write_lf(
        fn_dir / "player" / "start.mcfunction",
        "\n".join([
            'execute if score #phase mtg.match matches 1..2 if entity @s[tag=mtg.play] run return run tellraw @s {"text":"你正在参加当前对局，请在对局结束后观看教学。","color":"yellow"}',
            "execute unless entity @s[tag=mtg.member] run function mtgame:lobby/enroll",
            "execute unless score #built mttut.s matches 1 in minecraft:overworld run function mttut:stage/build",
            "execute if entity @s[tag=mtg.editor] run tag @s remove mtg.editor",
            "execute at @s run function mtgame:marker/release",
            "tag @s remove mtg.play",
            "tag @s remove mtg.watch",
            "tag @s add mttut.watching",
            "scoreboard players set @s mttut.s 0",
            "scoreboard players set @s mttut.sneak 0",
            "scoreboard players enable @s mt.exit",
            "execute unless score #active mttut.s matches 1 in minecraft:overworld run function mttut:director/begin",
            "function mttut:player/relatch",
            "title @s times 6 70 10",
            'title @s actionbar {"text":"按住潜行键或输入 /trigger mt.exit 可退出教学","color":"gray"}',
            "playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 0.8 1.1",
        ]),
    )

    write_lf(
        fn_dir / "player" / "stop.mcfunction",
        "\n".join([
            "tag @s remove mttut.watching",
            "scoreboard players reset @s mttut.s",
            "scoreboard players reset @s mttut.sneak",
            "spectate",
            "stopsound @s",
            "title @s clear",
            "function mtgame:lobby/return",
            'title @s actionbar {"text":"已退出新手教学","color":"aqua"}',
        ]),
    )

    write_lf(
        fn_dir / "player" / "finish.mcfunction",
        "\n".join([
            "tag @s remove mttut.watching",
            "scoreboard players reset @s mttut.s",
            "scoreboard players reset @s mttut.sneak",
            "spectate",
            "stopsound @s",
            "function mtgame:lobby/return",
            "playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2",
        ]),
    )

    write_lf(
        fn_dir / "director" / "begin.mcfunction",
        "\n".join([
            "function mttut:stage/reset",
            "scoreboard players set #t mttut.s 0",
            "scoreboard players set #active mttut.s 1",
        ]),
    )

    write_lf(
        fn_dir / "director" / "shutdown.mcfunction",
        "\n".join([
            "scoreboard players set #active mttut.s 0",
            "scoreboard players set #t mttut.s -1",
            "kill @e[tag=mttut.actor]",
            "kill @e[type=minecraft:item,x=188,y=135,z=13,dx=166,dy=16,dz=28]",
        ]),
    )

    write_lf(
        fn_dir / "tick.mcfunction",
        "\n".join([
            "execute unless score #built mttut.s matches 1 if loaded 192 140 16 if loaded 336 140 32 in minecraft:overworld run function mttut:stage/build",
            "execute unless score #active mttut.s matches 1 run return 0",
            "scoreboard players enable @a[tag=mttut.watching] mt.exit",
            "scoreboard players add @a[tag=mttut.watching] mttut.s 1",
            # ONLY active exit condition (besides /trigger mt.exit): hold Sneak continuously for >= 4 ticks (0.2s)
            "execute as @a[tag=mttut.watching] at @s if predicate mttut:is_sneaking run scoreboard players add @s mttut.sneak 1",
            "execute as @a[tag=mttut.watching] at @s unless predicate mttut:is_sneaking run scoreboard players set @s mttut.sneak 0",
            "execute as @a[tag=mttut.watching,scores={mttut.sneak=4..}] run function mttut:player/stop",
            "execute unless entity @a[tag=mttut.watching] run return run execute in minecraft:overworld run function mttut:director/shutdown",
            f'execute in minecraft:overworld unless entity {cam_uuid} run summon minecraft:item_display 196.6 143.02 22.0 {{UUID:{cam_ia},Tags:["mttut.cam"],Invulnerable:1b,teleport_duration:2}}',
            "gamemode spectator @a[tag=mttut.watching,gamemode=!spectator]",
            # Advance timeline FIRST so camera moves to its new tick position before locking/re-latching spectators
            "execute in minecraft:overworld run function mttut:director/step",
            # Post-chunk-stream re-latch handshake (guarantees ClientboundSetCameraPacket lands AFTER AddEntityPacket)
            # AND closed-loop anti-move guard: if any unlatched client moves > 0.8 blocks from cam, immediately relatch!
            "execute as @a[tag=mttut.watching,scores={mttut.s=1..3}] run function mttut:player/relatch",
            "execute as @a[tag=mttut.watching,scores={mttut.s=6}] run function mttut:player/relatch",
            "execute as @a[tag=mttut.watching,scores={mttut.s=12}] run function mttut:player/relatch",
            "execute as @a[tag=mttut.watching,scores={mttut.s=24}] run function mttut:player/relatch",
            "execute as @a[tag=mttut.watching] at @s unless entity @e[tag=mttut.cam,distance=..0.8] run function mttut:player/relatch",
            f"execute as @a[tag=mttut.watching] run spectate {cam_uuid} @s",
        ]),
    )

    # ==========================================================================
    # BAKE 4 INDEPENDENT C1-SMOOTH CAMERA SHOTS ACROSS 3 ENCLOSED SETS (1,200 TICKS)
    # ==========================================================================
    # Shot 1 (Set 1, t=0..385): Embedded Rock Vein Mining, Fenced Catwalk Teammate Immediate Rescue Sprint & Chase
    shot1_waypoints = [
        (0,   196.6, 141.4, 22.0,  203.2, 141.6, 30.8),  # Wide establishing: Warden left, embedded ores, Teammate behind Y=143 iron_bars!
        (95,  200.2, 141.4, 22.0,  205.6, 141.5, 30.8),  # Dolly East as Miner mines embedded Iron & Gold; Teammate patrols fenced catwalk
        (185, 202.8, 141.4, 22.0,  207.2, 141.6, 30.4),  # Frame Emerald buttress + Warden warning + West staircase & fenced catwalk
        (260, 204.8, 141.5, 21.9,  208.4, 141.4, 29.5),  # Cyan ambushes from N-E tunnel; Teammate immediately sprints West down stairs to help!
        (325, 207.4, 141.5, 22.0,  211.6, 141.1, 28.4),  # Teammate charges across floor just too late; Cyan loots emeralds & flees East!
        (385, 210.8, 141.4, 22.4,  218.2, 141.0, 27.8),  # Track both sprinting deep into the enclosed East Escape Tunnel (X=217..231)
    ]

    # Shot 2 (Set 2, t=386..579): Inside Sealed North Lane looking diagonally across Gate A, Pure Glass Z=30 & Gate B!
    shot2_waypoints = [
        (386, 265.6, 141.35, 26.65,  275.8, 140.95, 30.6),  # Inside sealed North Lane: solid Z=25 wall left, pure glass Z=30, South Lane right!
        (438, 267.4, 141.35, 26.65,  276.2, 140.95, 31.1),  # Respawned Miner touches Gate B panel -> Gate B opens & sealed Gate A slams on Cyan!
        (495, 268.4, 141.35, 26.70,  276.0, 140.90, 31.6),  # Cyan fires Wind Charge at (274,141,25) -> Gate A opens & Gate B crushes Miner!
        (579, 269.2, 141.35, 26.75,  276.4, 140.95, 30.8),  # Hold on crushed Miner inside Gate B as Cyan dashes through reopened Gate A
    ]

    # Shot 3 (Set 2 Reverse Angle inside Sealed East Corridor, t=580..795): Lever Lock-Out & Monster Tide Swarm
    shot3_waypoints = [
        (580, 282.4, 141.35, 27.15,  275.2, 140.95, 27.2),  # Reverse angle inside sealed East North Lane looking West through Gate A
        (655, 281.8, 141.40, 27.05,  273.2, 140.95, 26.0),  # Gate A seals Pursuer outside; Monster Tide pours from X=269..271 branch tunnel!
        (795, 281.0, 141.40, 27.15,  273.6, 140.90, 27.2),  # Monster Tide surrounds & eliminates trapped Pursuer behind unbypassable Gate A
    ]

    # Shot 4 (Set 3 Enclosed Cyan Base -> Weapon & Armor Unequip Upgrade -> Shift+Right-Click Enchant -> Slack -> Merchant -> Shaft, t=796..1580)
    TUT_TOTAL_TICKS = 1580
    shot4_waypoints = [
        (796,  305.2, 141.40, 32.0,  308.0, 140.85, 26.8),  # Cyan emerges from West tunnel onto Deposit Pad inside enclosed Cyan Base
        (875,  311.6, 141.25, 29.2,  314.8, 140.90, 23.2),  # Dolly into Blacksmith Forge Alcove: Right-Click weapon upgrade (Iron -> Diamond)
        (990,  311.8, 141.22, 28.8,  314.8, 140.95, 23.3),  # Hold close: Cyan takes Iron Helmet off head into mainhand -> upgrades to Diamond Helmet!
        (1100, 312.0, 141.15, 28.6,  314.8, 140.75, 23.3),  # Hold close on Blacksmith & Anvil: Shift + Right-Click crouching enchantment!
        (1230, 312.2, 141.38, 31.8,  315.0, 140.95, 24.4),  # Pull back slightly: Pickaxe order -> Cyan wanders South -> Blacksmith slacks off!
        (1345, 313.0, 141.35, 31.4,  315.4, 140.95, 23.6),  # Cyan hurries back to supervise -> Blacksmith finishes order
        (1425, 317.8, 141.35, 31.4,  322.2, 140.95, 23.4),  # Dolly East to Supply Merchant Stall: Golden Apples + Team Speed burst!
        (1505, 322.6, 141.30, 29.4,  332.5, 140.55, 27.0),  # Pan smoothly into the wide-open Outbound Launch Archway (X=328) & lit shaft!
        (1580, 325.6, 141.25, 28.0,  340.0, 139.75, 27.0),  # Watch Cyan sprint deep down the descending mine ramp & vanish around the bend!
    ]

    shot_map: dict[int, tuple[float, float, float, float, float]] = {}
    for wp in (shot1_waypoints, shot2_waypoints, shot3_waypoints, shot4_waypoints):
        shot_map.update(_eval_c1_hermite_shot(wp))

    assert len(shot_map) == TUT_TOTAL_TICKS + 1, f"Expected {TUT_TOTAL_TICKS + 1} camera frames, got {len(shot_map)}"
    cam_frames = [shot_map[t] for t in range(TUT_TOTAL_TICKS + 1)]
    max_ang_step = _audit_camera_smoothness(cam_frames)
    print(f"Tutorial camera smoothness verified: 4 shots, {TUT_TOTAL_TICKS + 1} frames, max non-cut angular speed = {max_ang_step:.3f} deg/tick")

    # Prepare per-tick command lists: tick_cmds[t]
    tick_cmds: dict[int, list[str]] = {t: [] for t in range(TUT_TOTAL_TICKS + 1)}

    # Pre-zero teleport_duration 1 tick BEFORE each hard scene cut so TeleportEntityPacket snaps in 0ms,
    # restore teleport_duration=2 1 tick AFTER the cut, and force spectator relatch across the cut!
    for cut_t in HARD_CUT_TICKS:
        tick_cmds[cut_t - 1].append(f"data modify entity {cam_uuid} teleport_duration set value 0")
        tick_cmds[cut_t + 1].append(f"data modify entity {cam_uuid} teleport_duration set value 2")

    for t, (cx, cy, cz, yaw, pitch) in enumerate(cam_frames):
        tick_cmds[t].append(
            f"tp {cam_uuid} {cx:.4f} {cy + 1.62:.4f} {cz:.4f} {yaw:.2f} {pitch:.2f}"
        )

    for cut_t in HARD_CUT_TICKS:
        for rl_t in (cut_t, cut_t + 2, cut_t + 5):
            tick_cmds[rl_t].append("execute as @a[tag=mttut.watching] run function mttut:player/relatch")

    # Helper for subtitles (concise, natural Chinese, zero raw IDs)
    def add_subtitle(tick: int, text: str, stay: int = 80, color: str = "yellow") -> None:
        tick_cmds[tick].extend([
            f"title @a[tag=mttut.watching] times 4 {stay} 8",
            f'title @a[tag=mttut.watching] subtitle {{"text":"{text}","color":"{color}"}}',
            'title @a[tag=mttut.watching] title {"text":""}',
        ])

    # Story Subtitles synchronized to the 4-shot choreography
    tick_cmds[6].extend([
        "title @a[tag=mttut.watching] times 6 40 8",
        'title @a[tag=mttut.watching] title {"text":"怪潮矿井","color":"gold","bold":true}',
        'title @a[tag=mttut.watching] subtitle {"text":"欢迎来到怪潮矿井","color":"yellow"}',
    ])
    add_subtitle(52,   "深入矿脉挖掘资源，率先存够绿宝石的队伍获胜", stay=68)
    add_subtitle(128,  "中央矿脉盛产高价值稀有矿物，但也潜伏着危险", stay=68)
    add_subtitle(202,  "携带绿宝石会持续发光暴露位置，背矿过多还会变得迟缓", stay=78)
    add_subtitle(292,  "阵亡会掉落全部绿宝石与半数其他矿物，队友赶来前就可能被单杀", stay=84)
    add_subtitle(392,  "徒手触碰磁石面板可读条开关矿闸，联动闸门开一侧会同时关另一侧", stay=74)
    add_subtitle(474,  "风弹远程击中磁石面板也能隔空切闸，关门瞬间可直接夹死门下的人", stay=96)
    add_subtitle(588,  "手持道具「矿闸拉杆」右键磁石面板可秒切锁闸，把追兵堵在门外", stay=84)
    add_subtitle(684,  "矿道中会定时涌出怪潮，善用矿闸就能引怪借刀杀人", stay=96)
    add_subtitle(804,  "踏上基地地砖即可自动存矿得分，并恢复生命状态", stay=68)
    add_subtitle(876,  "手持装备【直接右键】铁匠可升级材质（如石/铁升至铁/钻石）", stay=96)
    add_subtitle(982,  "穿在身上的护甲也可卸到主手交给铁匠升级或附魔，别忘了强化防具", stay=102, color="gold")
    add_subtitle(1096, "按住潜行【Shift + 右键】铁匠，则是为手中装备进行附魔强化", stay=112, color="aqua")
    add_subtitle(1222, "锻造期间要留在铁匠附近督工，走远了铁匠就会偷懒停工", stay=114)
    add_subtitle(1376, "队库资源既能找商人换取补给，也能解锁全队移速等永久增益", stay=96)
    add_subtitle(1490, "现在前往大厅选队就位，开启你的矿井博弈吧", stay=78, color="aqua")

    # ==========================================================================
    # SHOT 1 (Set 1, t=0..385): Embedded Ore Mining -> Immediate Staircase Rescue Sprint -> Chase!
    # ==========================================================================
    def arm_swing(t_local: int) -> float:
        return -58.0 + 42.0 * math.sin(t_local * 0.78)

    # Teammate patrols along the iron-barred upper catwalk (X=204.5 -> 208.2, Y=143.0, Z=32.5) during t=16..235
    for t in range(16, 236, 2):
        u_scan = (t - 16) / 220.0
        px = 204.5 + 3.7 * u_scan
        pyaw = 12.0 - 30.0 * u_scan
        leg = 14.0 * math.sin(t * 0.32)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.s1_pursuer,limit=1] {px:.3f} 143.0 32.5 {pyaw:.1f} 14",
            f"execute as @e[tag=mttut.s1_pursuer,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{leg:.1f}f,0f,0f],RightLeg:[{-leg:.1f}f,0f,0f]}}}}",
        ])

    # 1A. Orange Miner mines embedded Iron Ore at (203, 141, 31) -> breaks cleanly to minecraft:air at t=54!
    for t in range(10, 54):
        ang = arm_swing(t)
        tick_cmds[t].append(
            f"execute as @e[tag=mttut.orange_miner,limit=1] run data merge entity @s {{Pose:{{RightArm:[{ang:.1f}f,0f,8f]}}}}"
        )
        if t % 11 == 0:
            tick_cmds[t].append("playsound minecraft:block.deepslate.hit master @a[tag=mttut.watching] 203 141 31 0.8 1.0")
    tick_cmds[54].extend([
        "setblock 203 141 31 minecraft:air",
        'particle minecraft:block{block_state:{Name:"minecraft:deepslate_iron_ore"}} 203.5 141.5 30.9 0.22 0.22 0.22 0.05 26 normal',
        "playsound minecraft:block.deepslate.break master @a[tag=mttut.watching] 203 141 31 1.0 1.0",
        "playsound minecraft:entity.item.pickup master @a[tag=mttut.watching] 203 141 30 0.75 1.2",
    ])

    # 1B. Walk East along rock wall to embedded Gold Ore (206, 141, 31) & mine -> breaks to minecraft:air at t=110!
    for t in range(58, 76):
        u = (t - 58) / 18.0
        mx = 203.0 + (206.0 - 203.0) * u
        leg = 22.0 * math.sin(t * 0.5)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.orange_miner,limit=1] {mx:.3f} 140.0 29.6 -35 0",
            f"execute as @e[tag=mttut.orange_miner,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{leg:.1f}f,0f,0f],RightLeg:[{-leg:.1f}f,0f,0f]}}}}",
        ])
    tick_cmds[76].append("tp @e[tag=mttut.orange_miner,limit=1] 206.0 140.0 29.6 0 0")
    for t in range(77, 110):
        ang = arm_swing(t)
        tick_cmds[t].append(
            f"execute as @e[tag=mttut.orange_miner,limit=1] run data merge entity @s {{Pose:{{RightArm:[{ang:.1f}f,0f,8f],LeftLeg:[0f,0f,0f],RightLeg:[0f,0f,0f]}}}}"
        )
        if t % 11 == 0:
            tick_cmds[t].append("playsound minecraft:block.deepslate.hit master @a[tag=mttut.watching] 206 141 31 0.8 1.0")
    tick_cmds[110].extend([
        "setblock 206 141 31 minecraft:air",
        'particle minecraft:block{block_state:{Name:"minecraft:deepslate_gold_ore"}} 206.5 141.5 30.9 0.22 0.22 0.22 0.05 26 normal',
        "playsound minecraft:block.deepslate.break master @a[tag=mttut.watching] 206 141 31 1.0 1.0",
        "playsound minecraft:entity.item.pickup master @a[tag=mttut.watching] 206 141 30 0.75 1.3",
    ])

    # 1C. Step to protruding Emerald Buttress (209, 141, 30); Warden agitates -> Emerald breaks to minecraft:air at t=168!
    for t in range(114, 130):
        u = (t - 114) / 16.0
        mx = 206.0 + (208.2 - 206.0) * u
        mz = 29.6 + (28.8 - 29.6) * u
        tick_cmds[t].append(f"tp @e[tag=mttut.orange_miner,limit=1] {mx:.3f} 140.0 {mz:.3f} -35 0")
    tick_cmds[132].append("playsound minecraft:entity.warden.angry master @a[tag=mttut.watching] 195.8 141 28.5 0.85 1.0")
    for t in range(132, 168):
        ang = arm_swing(t)
        tick_cmds[t].append(
            f"execute as @e[tag=mttut.orange_miner,limit=1] run data merge entity @s {{Pose:{{RightArm:[{ang:.1f}f,0f,8f]}}}}"
        )
        if t % 10 == 0:
            tick_cmds[t].extend([
                "particle minecraft:angry_villager 195.8 143.4 28.5 0.35 0.3 0.35 0.0 5 normal",
                "particle minecraft:sculk_soul 195.8 142.0 28.5 0.3 0.45 0.3 0.02 6 normal",
                "playsound minecraft:block.deepslate.hit master @a[tag=mttut.watching] 209 141 30 0.8 1.05",
            ])
        if t % 20 == 0:
            tick_cmds[t].append("playsound minecraft:entity.warden.heartbeat master @a[tag=mttut.watching] 195.8 141 28.5 1.0 1.0")
    tick_cmds[168].extend([
        "setblock 209 141 30 minecraft:air",
        'particle minecraft:block{block_state:{Name:"minecraft:deepslate_emerald_ore"}} 209.3 141.5 29.9 0.24 0.24 0.24 0.05 28 normal',
        "particle minecraft:happy_villager 209.3 141.7 29.8 0.3 0.3 0.3 0.05 14 normal",
        "playsound minecraft:block.deepslate.break master @a[tag=mttut.watching] 209 141 30 1.0 1.0",
        "playsound minecraft:entity.experience_orb.pickup master @a[tag=mttut.watching] 209 141 30 0.85 1.2",
    ])
    tick_cmds[176].extend([
        "particle minecraft:sonic_boom 199.0 142.2 28.8 0 0 0 0 1 normal",
        "particle minecraft:sonic_boom 202.0 142.0 28.6 0 0 0 0 1 normal",
        "playsound minecraft:entity.warden.sonic_boom master @a[tag=mttut.watching] 199 141 28.8 0.65 1.15",
    ])

    # 1D. Overburdened & Glowing Orange Miner trudges slowly East (t=182..256) toward X=212.2
    tick_cmds[182].append(
        'execute as @e[tag=mttut.orange_miner,limit=1] run data merge entity @s {Glowing:1b,HandItems:[{id:"minecraft:stone_sword",count:1},{id:"minecraft:emerald",count:4}],Pose:{Head:[18f,0f,0f],Body:[20f,0f,0f],RightArm:[-15f,0f,12f],LeftArm:[-25f,0f,-12f]}}'
    )
    for t in range(184, 256):
        u = (t - 184) / 72.0
        mx = 208.2 + (212.2 - 208.2) * u
        mz = 28.8 + (27.6 - 28.8) * min(1.0, u * 1.8)
        wobble = 9.0 * math.sin(t * 0.35)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.orange_miner,limit=1] {mx:.3f} 140.0 {mz:.3f} -90 0",
            f"execute as @e[tag=mttut.orange_miner,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{wobble:.1f}f,0f,0f],RightLeg:[{-wobble:.1f}f,0f,0f]}}}}",
        ])
        if t % 9 == 0:
            tick_cmds[t].append(f"particle minecraft:smoke {mx:.2f} 140.2 {mz:.2f} 0.2 0.1 0.2 0.01 4 normal")

    # 1E. Cyan Hero sprints out of the enclosed North-East Side Tunnel (`X=214.2, Z=17.2 -> 26.9`) at t=226..248!
    tick_cmds[226].append(
        f'summon minecraft:armor_stand 214.2 140.0 17.2 {{Tags:["mttut.actor","mttut.cyan_hero"],NoGravity:1b,Invulnerable:1b,ShowArms:1b,NoBasePlate:1b,Rotation:[15f,0f],HandItems:[{{id:"minecraft:iron_sword",count:1}},{{}}],ArmorItems:{CYAN_HERO_ARMOR},Pose:{{RightArm:[-48f,0f,10f]}}}}'
    )
    for t in range(227, 249):
        u = (t - 227) / 22.0
        hx = 214.2 + (213.1 - 214.2) * u
        hz = 17.2 + (26.9 - 17.2) * u
        hy = 140.0 + (0.48 * math.sin(math.pi * (t - 237) / 12.0) if t >= 237 else 0.0)
        leg = 34.0 * math.sin(t * 0.7)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.cyan_hero,limit=1] {hx:.3f} {hy:.3f} {hz:.3f} 45 0",
            f"execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{leg:.1f}f,0f,0f],RightLeg:[{-leg:.1f}f,0f,0f]}}}}",
        ])

    # Hit #1 (Jump-Crit!) at t=248
    tick_cmds[248].extend([
        "execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{RightArm:[-95f,-20f,0f],LeftLeg:[0f,0f,0f],RightLeg:[0f,0f,0f]}}",
        "particle minecraft:crit 212.2 141.2 27.6 0.3 0.3 0.3 0.15 20 normal",
        "playsound minecraft:entity.player.attack.crit master @a[tag=mttut.watching] 212.5 141 27.5 1.0 1.0",
        "playsound minecraft:entity.player.hurt master @a[tag=mttut.watching] 212.2 141 27.6 0.9 1.0",
    ])

    # 1F. IMMEDIATE TEAMMATE RESCUE RESPONSE AT t=250 (NO HESITATION!):
    # Blocked by the floor-to-ceiling `iron_bars` catwalk cage at Z=31, the Orange Teammate immediately shouts,
    # sprints West down the visible stone staircase (`X=208.2 -> 199.5, Y=143 -> 140`), and charges East to save him!
    tick_cmds[250].extend([
        "execute as @e[tag=mttut.s1_pursuer,limit=1] run data merge entity @s {Pose:{Head:[8f,0f,0f],RightArm:[-115f,0f,10f]}}",
        "particle minecraft:angry_villager 208.2 145.0 32.5 0.25 0.2 0.25 0.0 7 normal",
        "playsound minecraft:entity.vindication_illager.ambient master @a[tag=mttut.watching] 208.2 143 32.5 0.9 1.0",
    ])
    # Sprint West along fenced catwalk (`X=208.2 -> 201.8`, t=251..266)
    for t in range(251, 267):
        ur = (t - 251) / 15.0
        px = 208.2 + (201.8 - 208.2) * ur
        pleg = 36.0 * math.sin(t * 0.75)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.s1_pursuer,limit=1] {px:.3f} 143.0 32.5 90 6",
            f"execute as @e[tag=mttut.s1_pursuer,limit=1] run data merge entity @s {{Pose:{{RightArm:[-70f,0f,10f],LeftLeg:[{pleg:.1f}f,0f,0f],RightLeg:[{-pleg:.1f}f,0f,0f]}}}}",
        ])
    # Bound down West stone staircase (`X=201.8 -> 199.5, Y=143.0 -> 140.0`, t=267..278), then step North through X=199 doorway!
    for t in range(267, 279):
        us = (t - 267) / 11.0
        px = 201.8 + (199.5 - 201.8) * us
        py = 143.0 - 3.0 * us
        pleg = 36.0 * math.sin(t * 0.75)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.s1_pursuer,limit=1] {px:.3f} {py:.3f} 32.5 90 8",
            f"execute as @e[tag=mttut.s1_pursuer,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{pleg:.1f}f,0f,0f],RightLeg:[{-pleg:.1f}f,0f,0f]}}}}",
        ])
    for t in range(279, 285):
        ud = (t - 279) / 5.0
        pz = 32.5 + (29.8 - 32.5) * ud
        pleg = 36.0 * math.sin(t * 0.75)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.s1_pursuer,limit=1] 199.5 140.0 {pz:.3f} 180 4",
            f"execute as @e[tag=mttut.s1_pursuer,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{pleg:.1f}f,0f,0f],RightLeg:[{-pleg:.1f}f,0f,0f]}}}}",
        ])
    # Charge full-tilt East across main hall floor (`X=199.5 -> 208.8`, t=285..309) trying to reach Miner at X=212.2!
    for t in range(285, 310):
        uf = (t - 285) / 24.0
        px = 199.5 + (208.8 - 199.5) * uf
        pz = 29.8 + (28.0 - 29.8) * min(1.0, uf * 1.8)
        pleg = 38.0 * math.sin(t * 0.78)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.s1_pursuer,limit=1] {px:.3f} 140.0 {pz:.3f} -90 0",
            f"execute as @e[tag=mttut.s1_pursuer,limit=1] run data merge entity @s {{Pose:{{RightArm:[-75f,0f,10f],LeftLeg:[{pleg:.1f}f,0f,0f],RightLeg:[{-pleg:.1f}f,0f,0f]}}}}",
        ])

    # Meanwhile during the rescue sprint: Miner swings weakly at t=266, Cyan lands Lethal Crit #2 at t=284!
    tick_cmds[258].append("execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{RightArm:[-35f,0f,10f]}}")
    tick_cmds[266].extend([
        "execute as @e[tag=mttut.orange_miner,limit=1] run data merge entity @s {Pose:{RightArm:[-60f,0f,10f]}}",
        "playsound minecraft:entity.player.attack.weak master @a[tag=mttut.watching] 212.2 141 27.6 0.9 0.8",
    ])
    tick_cmds[284].extend([
        "execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{RightArm:[-102f,-15f,0f]}}",
        "particle minecraft:crit 212.2 141.2 27.6 0.35 0.35 0.35 0.2 25 normal",
        "particle minecraft:poof 212.2 141.0 27.6 0.35 0.5 0.35 0.05 35 normal",
        "playsound minecraft:entity.player.attack.crit master @a[tag=mttut.watching] 212.5 141 27.5 1.0 1.05",
        "playsound minecraft:entity.player.death master @a[tag=mttut.watching] 212.2 141 27.6 1.0 1.0",
        "kill @e[tag=mttut.orange_miner]",
        'summon minecraft:item 212.1 140.3 27.4 {Tags:["mttut.actor","mttut.loot"],PickupDelay:32767s,Glowing:1b,Motion:[-0.05,0.18,-0.03],Item:{id:"minecraft:emerald",count:3}}',
        'summon minecraft:item 212.4 140.3 27.8 {Tags:["mttut.actor","mttut.loot"],PickupDelay:32767s,Glowing:1b,Motion:[0.05,0.20,0.04],Item:{id:"minecraft:emerald",count:2}}',
        'summon minecraft:item 212.0 140.3 27.9 {Tags:["mttut.actor","mttut.loot"],PickupDelay:32767s,Motion:[-0.04,0.16,0.05],Item:{id:"minecraft:gold_ingot",count:2}}',
        'summon minecraft:item 212.5 140.3 27.3 {Tags:["mttut.actor","mttut.loot"],PickupDelay:32767s,Motion:[0.04,0.16,-0.04],Item:{id:"minecraft:iron_ingot",count:2}}',
    ])

    # t=292..308: Cyan scoops up dropped Emeralds -> starts Glowing right as charging Orange Teammate reaches X=208.8!
    for t in range(292, 308):
        u = (t - 292) / 16.0
        hx = 213.1 + (212.3 - 213.1) * u
        hz = 26.9 + (27.6 - 26.9) * u
        tick_cmds[t].append(f"tp @e[tag=mttut.cyan_hero,limit=1] {hx:.3f} 140.0 {hz:.3f} 75 0")
    tick_cmds[308].extend([
        "kill @e[tag=mttut.loot]",
        "playsound minecraft:entity.item.pickup master @a[tag=mttut.watching] 212.3 140.5 27.6 1.0 1.1",
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Glowing:1b,HandItems:[{id:"minecraft:wind_charge",count:1},{id:"minecraft:emerald",count:3}],Pose:{RightArm:[-35f,0f,10f]}}',
    ])

    # t=310..385: Cyan sees Orange Teammate only 3.5 blocks away & bolts East deep into Set 1 Escape Tunnel (X=217..230)!
    for t in range(310, 386):
        uc = (t - 310) / 75.0
        hx = 212.3 + (228.5 - 212.3) * uc
        px = 208.8 + (224.8 - 208.8) * uc
        leg = 36.0 * math.sin(t * 0.72)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.cyan_hero,limit=1] {hx:.3f} 140.0 27.6 -90 0",
            f"tp @e[tag=mttut.s1_pursuer,limit=1] {px:.3f} 140.0 27.9 -90 0",
            f"execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{leg:.1f}f,0f,0f],RightLeg:[{-leg:.1f}f,0f,0f]}}}}",
            f"execute as @e[tag=mttut.s1_pursuer,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{-leg:.1f}f,0f,0f],RightLeg:[{leg:.1f}f,0f,0f]}}}}",
        ])

    # ==========================================================================
    # SHOT 2 (Set 2, t=386..579): Sealed Corridor Manual Switch Interlock + Wind Charge Counter-Crush!
    # ==========================================================================
    tick_cmds[386].extend([
        "kill @e[tag=mttut.s1_pursuer]",
        "tp @e[tag=mttut.cyan_hero,limit=1] 268.0 140.0 28.2 -90 0",
        f'summon minecraft:armor_stand 263.4 140.0 28.4 {{Tags:["mttut.actor","mttut.pursuer"],NoGravity:1b,Invulnerable:1b,ShowArms:1b,NoBasePlate:1b,Rotation:[-90f,0f],HandItems:[{{id:"minecraft:iron_axe",count:1}},{{}}],ArmorItems:{ORANGE_PURSUER_ARMOR},Pose:{{RightArm:[-65f,0f,10f]}}}}',
        f'summon minecraft:armor_stand 283.6 140.0 32.8 {{Tags:["mttut.actor","mttut.respawn_victim"],NoGravity:1b,Invulnerable:1b,ShowArms:1b,NoBasePlate:1b,Rotation:[90f,0f],HandItems:[{{id:"minecraft:iron_pickaxe",count:1}},{{}}],ArmorItems:{ORANGE_MINER_ARMOR},Pose:{{RightArm:[-30f,0f,8f]}}}}',
        "particle minecraft:totem_of_undying 283.6 141.1 32.8 0.35 0.55 0.35 0.12 22 normal",
        "playsound minecraft:item.totem.use master @a[tag=mttut.watching] 283.6 141 32.8 0.35 1.35",
    ])

    # t=387..422: Cyan sprints toward open Gate A (268.0 -> 273.2), Pursuer closes in (263.4 -> 269.6);
    # across pure glass Z=30, Respawned Miner jogs to Gate B's flush South-wall Lodestone panel (278, 141, 35)!
    for t in range(387, 423):
        u = (t - 387) / 36.0
        hx = 268.0 + (273.2 - 268.0) * u
        px = 263.4 + (269.6 - 263.4) * u
        vx = 283.6 + (278.0 - 283.6) * min(1.0, u * 1.25)
        vz = 32.8 + (33.8 - 32.8) * min(1.0, u * 1.25)
        vyaw = 90.0 if u < 0.8 else 0.0
        leg = 30.0 * math.sin(t * 0.62)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.cyan_hero,limit=1] {hx:.3f} 140.0 28.2 -90 0",
            f"tp @e[tag=mttut.pursuer,limit=1] {px:.3f} 140.0 28.4 -90 0",
            f"tp @e[tag=mttut.respawn_victim,limit=1] {vx:.3f} 140.0 {vz:.3f} {vyaw:.0f} 0",
            f"execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{leg:.1f}f,0f,0f],RightLeg:[{-leg:.1f}f,0f,0f]}}}}",
            f"execute as @e[tag=mttut.pursuer,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{-leg:.1f}f,0f,0f],RightLeg:[{leg:.1f}f,0f,0f]}}}}",
        ])

    # t=424..433: Respawned Miner MANUALLY switches Gate B's panel (278, 141, 35) -> Gate B opens, Gate A slams shut!
    tick_cmds[424].extend([
        "execute as @e[tag=mttut.respawn_victim,limit=1] run data merge entity @s {Pose:{RightArm:[-92f,0f,8f],LeftLeg:[0f,0f,0f],RightLeg:[0f,0f,0f]}}",
        "setblock 278 142 35 minecraft:waxed_copper_bulb[lit=true]",
        "particle minecraft:electric_spark 278.0 141.6 34.8 0.25 0.25 0.2 0.05 14 normal",
        "playsound minecraft:item.lodestone_compass.lock master @a[tag=mttut.watching] 278 141 35 1.0 1.15",
    ])
    tick_cmds[427].extend([
        "fill 276 140 31 276 142 34 minecraft:air",
        "setblock 276 144 31 minecraft:waxed_copper_bulb[lit=true]",
        "playsound minecraft:block.piston.contract master @a[tag=mttut.watching] 276 141 32.5 0.95 1.1",
        "particle minecraft:electric_spark 276.5 144.2 31.5 0.2 0.2 0.2 0.05 10 normal",
    ])
    tick_cmds[430].extend([
        "setblock 276 144 30 minecraft:waxed_copper_bulb[lit=false]",
        "particle minecraft:electric_spark 276.5 144.2 30.5 0.2 0.2 0.2 0.05 10 normal",
        "playsound minecraft:block.copper_bulb.turn_off master @a[tag=mttut.watching] 276 144 30 1.0 1.2",
    ])
    tick_cmds[433].extend([
        "fill 276 140 26 276 142 29 minecraft:iron_bars",
        "setblock 276 144 29 minecraft:waxed_copper_bulb[lit=false]",
        "setblock 274 142 25 minecraft:waxed_copper_bulb[lit=false]",
        "playsound minecraft:block.piston.extend master @a[tag=mttut.watching] 276 141 27.5 1.0 0.9",
        "playsound minecraft:block.anvil.place master @a[tag=mttut.watching] 276 141 27.5 0.55 1.2",
        "execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{LeftLeg:[0f,0f,0f],RightLeg:[0f,0f,0f]}}",
    ])

    # t=436..489: Respawned Miner walks into Gate B's doorway (276.0, 140.0, 32.5); Pursuer advances to X=271.2!
    for t in range(436, 490):
        uv = (t - 436) / 54.0
        vx = 278.0 + (276.0 - 278.0) * min(1.0, uv * 1.08)
        vz = 33.8 + (32.5 - 33.8) * min(1.0, uv * 1.4)
        px = 269.6 + (271.2 - 269.6) * uv
        vleg = 20.0 * math.sin(t * 0.48)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.respawn_victim,limit=1] {vx:.3f} 140.0 {vz:.3f} 90 0",
            f"execute as @e[tag=mttut.respawn_victim,limit=1] run data merge entity @s {{Pose:{{RightArm:[-30f,0f,8f],LeftLeg:[{vleg:.1f}f,0f,0f],RightLeg:[{-vleg:.1f}f,0f,0f]}}}}",
            f"tp @e[tag=mttut.pursuer,limit=1] {px:.3f} 140.0 28.4 -90 0",
        ])

    # t=468..484: Cornered Cyan Hero throws Wind Charge at Gate A's flush North-wall panel (274, 141, 25)!
    tick_cmds[468].extend([
        "tp @e[tag=mttut.cyan_hero,limit=1] 273.2 140.0 28.2 -162 -8",
        "execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{RightArm:[-95f,12f,0f]}}",
        'summon minecraft:item_display 273.4 141.35 27.6 {Tags:["mttut.actor","mttut.wind_proj"],item:{id:"minecraft:wind_charge",count:1},transformation:{scale:[0.85f,0.85f,0.85f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}}',
        "playsound minecraft:entity.wind_charge.throw master @a[tag=mttut.watching] 273.4 141 27.6 1.0 1.0",
    ])
    for t in range(469, 484):
        uw = (t - 468) / 16.0
        wx = 273.4 + (274.3 - 273.4) * uw
        wz = 27.6 + (25.6 - 27.6) * uw
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.wind_proj,limit=1] {wx:.3f} 141.35 {wz:.3f}",
            f"particle minecraft:cloud {wx:.2f} 141.35 {wz:.2f} 0.05 0.05 0.05 0.01 2 normal",
        ])

    # t=484: Wind Charge blasts (274, 141, 25) -> Gate A REOPENS & sparks flash South across conduit!
    tick_cmds[484].extend([
        "kill @e[tag=mttut.wind_proj]",
        "particle minecraft:gust_emitter_small 274.3 141.4 25.6 0 0 0 0 1 normal",
        "playsound minecraft:entity.wind_charge.wind_burst master @a[tag=mttut.watching] 274.3 141.4 25.6 1.0 1.0",
        "playsound minecraft:block.piston.contract master @a[tag=mttut.watching] 276 141 27.5 0.95 1.15",
        "fill 276 140 26 276 142 29 minecraft:air",
        "setblock 274 142 25 minecraft:waxed_copper_bulb[lit=true]",
        "setblock 276 144 29 minecraft:waxed_copper_bulb[lit=true]",
    ])
    tick_cmds[487].extend([
        "setblock 276 144 30 minecraft:waxed_copper_bulb[lit=true]",
        "particle minecraft:electric_spark 276.5 144.2 30.5 0.2 0.2 0.2 0.05 12 normal",
        "playsound minecraft:block.copper_bulb.turn_on master @a[tag=mttut.watching] 276 144 30 1.0 1.3",
    ])

    # t=490..507: GATE B SLAMS DOWN ON RESPAWNED MINER AT (276.0, 140.0, 32.5) — VISIBLY CRUSHED BEHIND GLASS!
    tick_cmds[489].append("fill 276 142 31 276 142 34 minecraft:iron_bars")
    tick_cmds[490].extend([
        "fill 276 140 31 276 141 34 minecraft:iron_bars",
        "setblock 276 144 31 minecraft:waxed_copper_bulb[lit=false]",
        "setblock 278 142 35 minecraft:waxed_copper_bulb[lit=false]",
        "tp @e[tag=mttut.respawn_victim,limit=1] 276.0 139.68 32.5 105 18",
        "execute as @e[tag=mttut.respawn_victim,limit=1] run data merge entity @s {Pose:{Head:[26f,15f,12f],Body:[14f,0f,10f],RightArm:[-125f,25f,30f],LeftArm:[-115f,-25f,-30f],LeftLeg:[20f,0f,-12f],RightLeg:[-18f,0f,12f]}}",
        "playsound minecraft:block.anvil.land master @a[tag=mttut.watching] 276 141 32.5 0.9 0.88",
        "playsound minecraft:entity.player.hurt master @a[tag=mttut.watching] 276 141 32.5 1.0 0.95",
        "particle minecraft:crit 276.0 141.1 32.5 0.25 0.35 0.25 0.15 22 normal",
        "particle minecraft:damage_indicator 276.0 141.4 32.5 0.25 0.25 0.25 0.08 8 normal",
    ])
    for crush_t in (495, 501):
        jitter_yaw = 118 if crush_t == 495 else 92
        tick_cmds[crush_t].extend([
            f"tp @e[tag=mttut.respawn_victim,limit=1] 276.0 139.58 32.5 {jitter_yaw} 22",
            "playsound minecraft:entity.player.hurt master @a[tag=mttut.watching] 276 141 32.5 0.9 0.9",
            "particle minecraft:damage_indicator 276.0 141.3 32.5 0.2 0.25 0.2 0.06 6 normal",
        ])
    tick_cmds[507].extend([
        "playsound minecraft:entity.player.death master @a[tag=mttut.watching] 276 141 32.5 1.0 1.0",
        "particle minecraft:poof 276.0 140.9 32.5 0.32 0.55 0.32 0.05 42 normal",
        "kill @e[tag=mttut.respawn_victim]",
        'summon minecraft:item 275.8 140.2 32.5 {Tags:["mttut.actor","mttut.crush_drop"],PickupDelay:32767s,Motion:[-0.04,0.14,0.0],Item:{id:"minecraft:iron_pickaxe",count:1}}',
    ])

    # t=512..578: Cyan sprints East through newly opened Gate A (273.2 -> 278.4) as Pursuer lunges to X=274.2!
    tick_cmds[510].append(
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{id:"minecraft:iron_sword",count:1},{id:"minecraft:emerald",count:3}],Pose:{RightArm:[-35f,0f,10f]}}'
    )
    for t in range(512, 579):
        u = (t - 512) / 66.0
        hx = 273.2 + (278.4 - 273.2) * min(1.0, u * 1.25)
        px = 271.2 + (274.2 - 271.2) * min(1.0, u * 1.2)
        leg = 28.0 * math.sin(t * 0.6) if u < 0.82 else 0.0
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.cyan_hero,limit=1] {hx:.3f} 140.0 28.0 -90 0",
            f"tp @e[tag=mttut.pursuer,limit=1] {px:.3f} 140.0 28.2 -90 0",
            f"execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{leg:.1f}f,0f,0f],RightLeg:[{-leg:.1f}f,0f,0f]}}}}",
        ])

    # ==========================================================================
    # SHOT 3 (Set 2 Reverse Angle inside Sealed Corridor, t=580..795): Handheld Gate-Lever Item Lock-Out & Monster Tide
    # ==========================================================================
    # Cyan Hero crosses Gate A and pulls out the handheld "矿闸拉杆" item (glinting tripwire_hook model!) in mainhand!
    tick_cmds[582].extend([
        "tp @e[tag=mttut.cyan_hero,limit=1] 278.0 140.0 26.8 175 -6",
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{id:"minecraft:tripwire_hook",count:1,components:{"minecraft:enchantment_glint_override":true}},{id:"minecraft:emerald",count:3}],Pose:{RightArm:[-52f,-8f,8f],LeftLeg:[0f,0f,0f],RightLeg:[0f,0f,0f]}}',
    ])
    # Raise handheld glinting tripwire_hook ("矿闸拉杆") clearly before using it on Lodestone panel (278, 141, 25)
    tick_cmds[596].append(
        "execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{RightArm:[-72f,-4f,6f]}}"
    )
    tick_cmds[608].extend([
        # Right-click Lodestone panel (278, 141, 25) with handheld "矿闸拉杆" -> consumes 1 item & instantly slams Gate A shut!
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{id:"minecraft:iron_sword",count:1},{id:"minecraft:emerald",count:3}],Pose:{RightArm:[-102f,0f,4f]}}',
        "playsound minecraft:item.lodestone_compass.lock master @a[tag=mttut.watching] 278 141 25 1.0 1.25",
        "playsound minecraft:block.piston.extend master @a[tag=mttut.watching] 276 141 27.5 1.0 0.9",
        "particle minecraft:electric_spark 278.5 141.4 25.8 0.22 0.22 0.15 0.06 18 normal",
        "particle minecraft:enchanted_hit 278.3 141.3 25.9 0.18 0.18 0.18 0.08 12 normal",
        "fill 276 140 26 276 142 29 minecraft:iron_bars",
        "fill 276 140 31 276 142 34 minecraft:air",
        "setblock 274 142 25 minecraft:waxed_copper_bulb[lit=false]",
        "setblock 278 142 25 minecraft:waxed_copper_bulb[lit=false]",
        "setblock 276 144 29 minecraft:waxed_copper_bulb[lit=false]",
        "setblock 276 144 31 minecraft:waxed_copper_bulb[lit=true]",
    ])
    tick_cmds[618].append(
        "execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{RightArm:[-35f,0f,10f]}}"
    )
    tick_cmds[622].append("tp @e[tag=mttut.pursuer,limit=1] 274.6 140.0 27.6 -90 0")

    # t=652: Monster Tide emerges from enclosed North Side Branch Tunnel (X=269..271, Z=19..24)
    tick_cmds[652].extend([
        "playsound minecraft:entity.zombie.ambient master @a[tag=mttut.watching] 270 141 22 1.0 0.9",
        "playsound minecraft:entity.skeleton.ambient master @a[tag=mttut.watching] 270 141 21 1.0 1.0",
        'summon minecraft:husk 269.6 140.0 21.6 {Tags:["mttut.actor","mttut.tide_1"],NoAI:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,Rotation:[-25f,0f],HandItems:[{id:"minecraft:iron_sword",count:1},{}]}',
        'summon minecraft:husk 271.2 140.0 21.0 {Tags:["mttut.actor","mttut.tide_2"],NoAI:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,Rotation:[-15f,0f],HandItems:[{id:"minecraft:iron_sword",count:1},{}]}',
        'summon minecraft:husk 270.3 140.0 20.0 {Tags:["mttut.actor","mttut.tide_3"],NoAI:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,Rotation:[-20f,0f]}',
        'summon minecraft:skeleton 270.5 140.0 19.2 {Tags:["mttut.actor","mttut.tide_4"],NoAI:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,Rotation:[-20f,0f],HandItems:[{id:"minecraft:bow",count:1},{}]}',
    ])

    # L-shaped march: walk straight South out of X=269..271 tunnel mouth into Z>=26.5 FIRST, then turn East to surround Pursuer!
    for t in range(655, 729):
        ut = (t - 655) / 73.0
        if ut < 0.55:
            u_out = ut / 0.55
            x1, z1, yw1 = 269.6, 21.6 + (26.8 - 21.6) * u_out, 0
            x2, z2, yw2 = 271.2, 21.0 + (26.5 - 21.0) * u_out, 0
            x3, z3, yw3 = 270.3, 20.0 + (27.8 - 20.0) * u_out, 0
            x4, z4, yw4 = 270.5, 19.2 + (26.4 - 19.2) * u_out, 0
        else:
            u_east = (ut - 0.55) / 0.45
            x1, z1, yw1 = 269.6 + (273.5 - 269.6) * u_east, 26.8 + (27.0 - 26.8) * u_east, -85
            x2, z2, yw2 = 271.2 + (274.7 - 271.2) * u_east, 26.5 + (26.6 - 26.5) * u_east, -80
            x3, z3, yw3 = 270.3 + (273.4 - 270.3) * u_east, 27.8 + (28.4 - 27.8) * u_east, -90
            x4, z4, yw4 = 270.5 + (271.8 - 270.5) * u_east, 26.4 + (26.8 - 26.4) * u_east, -75
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.tide_1,limit=1] {x1:.3f} 140.0 {z1:.3f} {yw1} 0",
            f"tp @e[tag=mttut.tide_2,limit=1] {x2:.3f} 140.0 {z2:.3f} {yw2} 0",
            f"tp @e[tag=mttut.tide_3,limit=1] {x3:.3f} 140.0 {z3:.3f} {yw3} 0",
            f"tp @e[tag=mttut.tide_4,limit=1] {x4:.3f} 140.0 {z4:.3f} {yw4} 0",
        ])
    tick_cmds[710].append("tp @e[tag=mttut.pursuer,limit=1] 274.5 140.0 27.6 115 0")

    for hit_t in (732, 750, 768):
        tick_cmds[hit_t].extend([
            "particle minecraft:damage_indicator 274.5 141.3 27.6 0.25 0.25 0.25 0.1 8 normal",
            "playsound minecraft:entity.player.hurt master @a[tag=mttut.watching] 274.5 141 27.6 0.85 1.0",
        ])
    tick_cmds[784].extend([
        "particle minecraft:poof 274.5 141.0 27.6 0.35 0.5 0.35 0.05 35 normal",
        "playsound minecraft:entity.player.death master @a[tag=mttut.watching] 274.5 141 27.6 0.9 1.0",
        "kill @e[tag=mttut.pursuer]",
    ])

    # ==========================================================================
    # SHOT 4 (Set 3 Cyan Base, t=796..1200): Incoming Tunnel -> Base Stations -> Open Descending Mine Shaft!
    # ==========================================================================
    tick_cmds[796].extend([
        "kill @e[tag=mttut.tide_1]",
        "kill @e[tag=mttut.tide_2]",
        "kill @e[tag=mttut.tide_3]",
        "kill @e[tag=mttut.tide_4]",
        "kill @e[tag=mttut.crush_drop]",
        "tp @e[tag=mttut.cyan_hero,limit=1] 300.8 140.0 27.0 -90 0",
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Glowing:1b,HandItems:[{id:"minecraft:iron_sword",count:1},{id:"minecraft:emerald",count:3}],Pose:{RightArm:[-35f,0f,10f]}}',
    ])

    # t=797..830: Cyan emerges out of the West Mine Tunnel (X=300.8 -> 308.0) onto the Cyan Deposit Pad!
    for t in range(797, 831):
        u = (t - 797) / 33.0
        hx = 300.8 + (308.0 - 300.8) * u
        leg = 24.0 * math.sin(t * 0.55)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.cyan_hero,limit=1] {hx:.3f} 140.0 27.0 -90 0",
            f"execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{leg:.1f}f,0f,0f],RightLeg:[{-leg:.1f}f,0f,0f]}}}}",
        ])
    tick_cmds[832].extend([
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Glowing:0b,HandItems:[{id:"minecraft:iron_sword",count:1},{}],Pose:{LeftLeg:[0f,0f,0f],RightLeg:[0f,0f,0f]}}',
        "particle minecraft:happy_villager 308.0 141.0 27.0 0.5 0.6 0.5 0.05 28 normal",
        "particle minecraft:heart 308.0 141.8 27.0 0.35 0.3 0.35 0.02 8 normal",
        "playsound minecraft:entity.player.levelup master @a[tag=mttut.watching] 308 141 27 0.8 1.3",
    ])

    # t=852..884: Cyan walks to Blacksmith Forge Alcove (314.8, 140.0, 24.3) holding Iron Sword
    for t in range(852, 885):
        u = (t - 852) / 32.0
        hx = 308.0 + (314.8 - 308.0) * u
        hz = 27.0 + (24.3 - 27.0) * u
        leg = 20.0 * math.sin(t * 0.5)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.cyan_hero,limit=1] {hx:.3f} 140.0 {hz:.3f} -160 0",
            f"execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{leg:.1f}f,0f,0f],RightLeg:[{-leg:.1f}f,0f,0f]}}}}",
        ])
    tick_cmds[885].append("tp @e[tag=mttut.cyan_hero,limit=1] 314.8 140.0 24.3 175 0")

    # BEAT 4A (t=888..985): Stand & DIRECT RIGHT-CLICK Blacksmith -> Material Upgrade (Iron Sword -> Diamond Sword)!
    tick_cmds[890].extend([
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{Body:[0f,0f,0f],Head:[0f,0f,0f],RightArm:[-92f,0f,6f],LeftLeg:[0f,0f,0f],RightLeg:[0f,0f,0f]}}',
        "playsound minecraft:entity.villager.yes master @a[tag=mttut.watching] 315.5 141 22.5 0.9 1.05",
    ])
    tick_cmds[898].extend([
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{},{}],Pose:{RightArm:[-28f,0f,8f]}}',
        'summon minecraft:item_display 314.5 141.12 23.4 {Tags:["mttut.actor","mttut.anvil_sword"],item:{id:"minecraft:iron_sword",count:1},transformation:{scale:[0.78f,0.78f,0.78f],left_rotation:[0.7071f,0f,0f,0.7071f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}}',
        "playsound minecraft:block.anvil.place master @a[tag=mttut.watching] 314.5 141 23.4 0.65 1.1",
    ])
    for forge_t in (918, 940):
        tick_cmds[forge_t].extend([
            "playsound minecraft:block.anvil.use master @a[tag=mttut.watching] 314.5 141 23.4 0.78 1.05",
            "particle minecraft:lava 314.5 141.2 23.4 0.16 0.1 0.16 0.02 9 normal",
            "particle minecraft:crit 314.5 141.25 23.4 0.2 0.12 0.2 0.06 10 normal",
        ])
    # t=962: Upgrade finishes! Iron Sword upgrades cleanly to unenchanted Diamond Sword!
    tick_cmds[962].extend([
        "kill @e[tag=mttut.anvil_sword]",
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{id:"minecraft:diamond_sword",count:1},{}],Pose:{RightArm:[-58f,-8f,8f]}}',
        "playsound minecraft:block.anvil.use master @a[tag=mttut.watching] 314.5 141 23.4 0.9 1.25",
        "playsound minecraft:entity.experience_orb.pickup master @a[tag=mttut.watching] 314.8 141 24.3 0.8 1.2",
        "particle minecraft:happy_villager 314.8 141.3 23.9 0.3 0.3 0.3 0.05 16 normal",
    ])

    # BEAT 4A-2 (t=984..1084): Unequip Worn Armor (Iron Helmet -> Mainhand) -> Upgrade at Blacksmith -> Re-equip Diamond Helmet!
    cyan_no_helm_armor = (
        f'[{{id:"minecraft:iron_boots",count:1}},'
        f'{{id:"minecraft:leather_leggings",count:1,components:{{"minecraft:dyed_color":{{rgb:{CYAN_RGB}}}}}}},'
        f'{{id:"minecraft:leather_chestplate",count:1,components:{{"minecraft:dyed_color":{{rgb:{CYAN_RGB}}}}}}},'
        f'{{}}]'
    )
    cyan_dia_helm_armor = (
        f'[{{id:"minecraft:iron_boots",count:1}},'
        f'{{id:"minecraft:leather_leggings",count:1,components:{{"minecraft:dyed_color":{{rgb:{CYAN_RGB}}}}}}},'
        f'{{id:"minecraft:leather_chestplate",count:1,components:{{"minecraft:dyed_color":{{rgb:{CYAN_RGB}}}}}}},'
        f'{{id:"minecraft:diamond_helmet",count:1}}]'
    )
    tick_cmds[986].extend([
        f'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {{ArmorItems:{cyan_no_helm_armor},HandItems:[{{id:"minecraft:iron_helmet",count:1}},{{}}],Pose:{{Head:[-8f,0f,0f],RightArm:[-118f,-12f,0f]}}}}',
        "playsound minecraft:item.armor.equip_iron master @a[tag=mttut.watching] 314.8 141.5 24.3 1.0 0.9",
    ])
    tick_cmds[1002].extend([
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{},{}],Pose:{Head:[0f,0f,0f],RightArm:[-88f,0f,6f]}}',
        'summon minecraft:item_display 314.5 141.18 23.4 {Tags:["mttut.actor","mttut.anvil_sword"],item:{id:"minecraft:iron_helmet",count:1},transformation:{scale:[0.72f,0.72f,0.72f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}}',
        "playsound minecraft:block.anvil.place master @a[tag=mttut.watching] 314.5 141 23.4 0.65 1.15",
    ])
    for hforge_t in (1022, 1042):
        tick_cmds[hforge_t].extend([
            "playsound minecraft:block.anvil.use master @a[tag=mttut.watching] 314.5 141 23.4 0.8 1.1",
            "particle minecraft:lava 314.5 141.2 23.4 0.16 0.1 0.16 0.02 9 normal",
        ])
    tick_cmds[1060].extend([
        "kill @e[tag=mttut.anvil_sword]",
        f'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {{ArmorItems:{cyan_dia_helm_armor},HandItems:[{{id:"minecraft:diamond_sword",count:1}},{{}}],Pose:{{Head:[-6f,0f,0f],RightArm:[-115f,-10f,0f]}}}}',
        "playsound minecraft:item.armor.equip_diamond master @a[tag=mttut.watching] 314.8 141.5 24.3 1.0 1.15",
        "playsound minecraft:entity.experience_orb.pickup master @a[tag=mttut.watching] 314.8 141 24.3 0.8 1.25",
        "particle minecraft:happy_villager 314.8 141.6 24.2 0.3 0.3 0.3 0.05 16 normal",
    ])
    tick_cmds[1076].append(
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{Head:[0f,0f,0f],RightArm:[-48f,0f,8f]}}'
    )

    # BEAT 4B (t=1096..1212): Crouch / Sneak (SHIFT + RIGHT-CLICK) Blacksmith -> Enchantment!
    # Cyan visibly crouches (knees bent, torso leaned forward 24 deg, slight crouch drop) and right-clicks Blacksmith!
    tick_cmds[1106].extend([
        "tp @e[tag=mttut.cyan_hero,limit=1] 314.8 139.88 24.2 175 8",
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {Pose:{Head:[16f,0f,0f],Body:[24f,0f,0f],RightArm:[-68f,0f,8f],LeftArm:[-18f,0f,-10f],LeftLeg:[-28f,0f,0f],RightLeg:[-28f,0f,0f]}}',
        "particle minecraft:cloud 314.8 140.05 24.2 0.18 0.05 0.18 0.01 4 normal",
    ])
    tick_cmds[1120].extend([
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{},{}],Pose:{Head:[16f,0f,0f],Body:[24f,0f,0f],RightArm:[-102f,0f,6f],LeftLeg:[-28f,0f,0f],RightLeg:[-28f,0f,0f]}}',
        'summon minecraft:item_display 314.5 141.12 23.4 {Tags:["mttut.actor","mttut.anvil_sword"],item:{id:"minecraft:diamond_sword",count:1},transformation:{scale:[0.78f,0.78f,0.78f],left_rotation:[0.7071f,0f,0f,0.7071f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}}',
        "playsound minecraft:block.enchantment_table.use master @a[tag=mttut.watching] 314.5 141 23.4 0.9 0.95",
        "particle minecraft:enchant 314.5 141.8 23.4 0.45 0.45 0.45 0.45 36 normal",
    ])
    for ench_t in (1140, 1160):
        tick_cmds[ench_t].extend([
            "particle minecraft:enchant 314.5 141.7 23.4 0.4 0.4 0.4 0.4 28 normal",
            "particle minecraft:enchanted_hit 314.5 141.25 23.4 0.22 0.2 0.22 0.08 14 normal",
        ])
    # t=1182: Enchanting finishes -> Cyan stands back up holding glowing Enchanted Diamond Sword!
    tick_cmds[1182].extend([
        "kill @e[tag=mttut.anvil_sword]",
        "tp @e[tag=mttut.cyan_hero,limit=1] 314.8 140.0 24.3 175 0",
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{id:"minecraft:diamond_sword",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:sharpness":1}}}},{}],Pose:{Head:[0f,0f,0f],Body:[0f,0f,0f],RightArm:[-60f,-8f,8f],LeftLeg:[0f,0f,0f],RightLeg:[0f,0f,0f]}}',
        "particle minecraft:enchanted_hit 314.8 141.35 24.1 0.32 0.4 0.32 0.12 28 normal",
        "playsound minecraft:block.enchantment_table.use master @a[tag=mttut.watching] 314.5 141 24.1 1.0 1.18",
    ])

    # BEAT 4C (t=1218..1364): Third Order (Pickaxe) -> Wander Away -> Blacksmith Slacks Off -> Return to Finish!
    tick_cmds[1226].extend([
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{id:"minecraft:iron_pickaxe",count:1},{}],Pose:{RightArm:[-90f,0f,6f]}}',
    ])
    tick_cmds[1234].extend([
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{},{}],Pose:{RightArm:[-28f,0f,8f]}}',
        'summon minecraft:item_display 314.5 141.12 23.4 {Tags:["mttut.actor","mttut.anvil_sword"],item:{id:"minecraft:iron_pickaxe",count:1},transformation:{scale:[0.78f,0.78f,0.78f],left_rotation:[0.7071f,0f,0f,0.7071f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}}',
        "playsound minecraft:block.anvil.use master @a[tag=mttut.watching] 314.5 141 23.4 0.72 1.0",
    ])
    # t=1248..1280: Cyan wanders South (Z=24.3 -> 29.6) -> Blacksmith visibly turns away & slacks off!
    for t in range(1248, 1281):
        u = (t - 1248) / 32.0
        hz = 24.3 + (29.6 - 24.3) * u
        leg = 18.0 * math.sin(t * 0.48)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.cyan_hero,limit=1] 314.8 140.0 {hz:.3f} 0 0",
            f"execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{leg:.1f}f,0f,0f],RightLeg:[{-leg:.1f}f,0f,0f]}}}}",
        ])

    tick_cmds[1284].extend([
        "tp @e[tag=mttut.smith,limit=1] 315.5 140.0 22.5 65 34",
        "playsound minecraft:entity.villager.no master @a[tag=mttut.watching] 315.5 141 22.5 0.95 0.85",
        "particle minecraft:angry_villager 315.5 142.1 22.5 0.2 0.2 0.2 0.0 5 normal",
    ])
    for t in (1290, 1302, 1314):
        tick_cmds[t].append("particle minecraft:smoke 315.5 142.0 22.5 0.15 0.15 0.15 0.01 6 normal")

    # t=1320..1344: Cyan hurries back to supervise Blacksmith -> Blacksmith resumes & finishes!
    for t in range(1320, 1345):
        u = (t - 1320) / 24.0
        hz = 29.6 + (24.3 - 29.6) * u
        leg = 26.0 * math.sin(t * 0.6)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.cyan_hero,limit=1] 314.8 140.0 {hz:.3f} 175 0",
            f"execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {{Pose:{{LeftLeg:[{leg:.1f}f,0f,0f],RightLeg:[{-leg:.1f}f,0f,0f]}}}}",
        ])

    tick_cmds[1346].extend([
        "tp @e[tag=mttut.smith,limit=1] 315.5 140.0 22.5 10 0",
        "playsound minecraft:block.anvil.use master @a[tag=mttut.watching] 314.5 141 23.4 0.82 1.15",
        "particle minecraft:lava 314.5 141.2 23.4 0.2 0.1 0.2 0.03 12 normal",
    ])
    tick_cmds[1364].extend([
        "kill @e[tag=mttut.anvil_sword]",
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{id:"minecraft:diamond_sword",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:sharpness":1}}}},{id:"minecraft:diamond_pickaxe",count:1}],Pose:{LeftLeg:[0f,0f,0f],RightLeg:[0f,0f,0f]}}',
        "particle minecraft:happy_villager 314.8 141.3 24.1 0.3 0.3 0.3 0.05 16 normal",
        "playsound minecraft:entity.experience_orb.pickup master @a[tag=mttut.watching] 314.8 141 24.3 0.85 1.25",
    ])

    # t=1380..1412: Cyan walks East to Supply Merchant Market Stall (322.2, 140.0, 24.4) -> Golden Apples + Team Speed!
    for t in range(1380, 1413):
        u = (t - 1380) / 32.0
        hx = 314.8 + (322.2 - 314.8) * u
        tick_cmds[t].append(f"tp @e[tag=mttut.cyan_hero,limit=1] {hx:.3f} 140.0 24.4 -130 0")
    tick_cmds[1413].append("tp @e[tag=mttut.cyan_hero,limit=1] 322.2 140.0 24.4 180 0")

    tick_cmds[1418].extend([
        'execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {HandItems:[{id:"minecraft:diamond_sword",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:sharpness":1}}}},{id:"minecraft:golden_apple",count:2}]}',
        "playsound minecraft:entity.villager.yes master @a[tag=mttut.watching] 322.5 141 22.5 0.9 1.1",
        "particle minecraft:happy_villager 322.5 141.5 22.5 0.3 0.4 0.3 0.05 14 normal",
    ])
    tick_cmds[1448].extend([
        "playsound minecraft:block.beacon.power_select master @a[tag=mttut.watching] 322.2 141 24.4 1.0 1.25",
        "particle minecraft:cloud 322.2 140.3 24.4 0.5 0.2 0.5 0.08 28 normal",
        "particle minecraft:end_rod 322.2 141.0 24.4 0.4 0.6 0.4 0.06 22 normal",
    ])

    # t=1478..1566: Speed-boosted Cyan Hero sprints THROUGH the wide-open Launch Archway (X=328),
    # descends the real stepped blue-ice mine shaft (X=328..345, Y=140 -> 138), and rounds the South bend (Z=27 -> 33)!
    for t in range(1478, 1567):
        u = (t - 1478) / 88.0
        if u < 0.80:
            u1 = u / 0.80
            hx = 322.2 + (345.5 - 322.2) * u1
            hz = 24.4 + (27.0 - 24.4) * min(1.0, u1 * 3.0)
            hyaw = -90.0
        else:
            u2 = (u - 0.80) / 0.20
            hx = 345.5 + (346.2 - 345.5) * u2
            hz = 27.0 + (33.2 - 27.0) * u2
            hyaw = -15.0
        if hx < 336.0:
            hy = 140.0
        elif hx < 337.0:
            hy = 140.0 - (hx - 336.0) * 1.0
        elif hx < 341.0:
            hy = 139.0
        elif hx < 342.0:
            hy = 139.0 - (hx - 341.0) * 1.0
        else:
            hy = 138.0
        leg = 38.0 * math.sin(t * 0.78)
        tick_cmds[t].extend([
            f"tp @e[tag=mttut.cyan_hero,limit=1] {hx:.3f} {hy:.3f} {hz:.3f} {hyaw:.0f} 0",
            f"execute as @e[tag=mttut.cyan_hero,limit=1] run data merge entity @s {{Pose:{{Body:[12f,0f,0f],RightArm:[-50f,0f,10f],LeftLeg:[{leg:.1f}f,0f,0f],RightLeg:[{-leg:.1f}f,0f,0f]}}}}",
        ])
        if t % 2 == 0:
            tick_cmds[t].append(f"particle minecraft:cloud {hx - 0.35:.2f} {hy + 0.15:.2f} {hz:.2f} 0.15 0.08 0.15 0.03 3 normal")

    tick_cmds[TUT_TOTAL_TICKS].extend([
        "execute as @a[tag=mttut.watching] run function mttut:player/finish",
        "function mttut:director/shutdown",
    ])

    # Emit 15 bucketed step files (`bucket_0`..`bucket_14`, 100 ticks each) for tiny O(1) per-tick command overhead
    num_buckets = (TUT_TOTAL_TICKS // 100) + 1
    step_lines = []
    for b_idx in range(num_buckets):
        t_start = b_idx * 100
        t_end = min(TUT_TOTAL_TICKS, t_start + 99)
        b_lines = []
        for t in range(t_start, t_end + 1):
            for c in tick_cmds[t]:
                b_lines.append(f"execute if score #t mttut.s matches {t} run {c}")
        write_lf(fn_dir / "director" / f"bucket_{b_idx}.mcfunction", "\n".join(b_lines))
        step_lines.append(
            f"execute if score #t mttut.s matches {t_start}..{t_end} run function mttut:director/bucket_{b_idx}"
        )

    step_lines.append("execute if score #active mttut.s matches 1 run scoreboard players add #t mttut.s 1")
    write_lf(fn_dir / "director" / "step.mcfunction", "\n".join(step_lines))


if __name__ == "__main__":
    deploy_editor_and_lobby_hooks()
    deploy_animated_tutorial()
    print("DEPLOY_EDITOR_AND_TUTORIAL_OK")
