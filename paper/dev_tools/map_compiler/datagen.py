"""
Full 4-Datapack Multi-Map Code Emitter & Router Synchronizer (`datagen.py`).
Compiles a `VoxelGrid` + `MapSpec` into `minetide_maps`, `minetide_npcs`, `minetide_switchyard`,
and updates `dev_tools/map_registry.json` + all 140+ multi-map router functions & JSON predicates
while preserving Map 1 (`classic`) and Map 2 (`shaft`) 100% intact.
"""
from __future__ import annotations
import json
import math
import os
import shutil
import uuid
from typing import Any
from .flowfield import FlowFieldResult, bake_flowfield
from .schema import (
    AABB,
    BaseStationSpec,
    GateSpec,
    MapSpec,
    UNIVERSAL_ENVELOPE,
)
from .validator import ValidationReport, base_block_id, is_walkable_support, validate_map
from .voxel import VoxelGrid, _compute_difference_air_fills

ARENA_SEL_FULL = "x=-32,y=32,z=-32,dx=191,dy=94,dz=191"


def _write_lf(path: str, content: str) -> None:
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(content.rstrip("\n") + "\n")


def _uuid_to_int_array(u: uuid.UUID) -> str:
    b = u.bytes
    ints = [int.from_bytes(b[i : i + 4], "big", signed=True) for i in range(0, 16, 4)]
    return f"[I;{ints[0]},{ints[1]},{ints[2]},{ints[3]}]"


def _det_uuid(seed_str: str) -> tuple[str, str]:
    u = uuid.uuid5(uuid.NAMESPACE_OID, f"minetide:{seed_str}")
    return str(u), _uuid_to_int_array(u)


def render_unicode_minimap_json(grid: VoxelGrid, spec: MapSpec, cols: int = 24, rows: int = 21) -> tuple[str, int, int, int]:
    """
    Renders a 24x21 Unicode full-block (`█`) tactical mini-map of the compiled `VoxelGrid`
    matching MineTide's base screen color legend:
      - `#17242e`: void/hull
      - `#64e9f1`: North/Cyan base
      - `#ffbb63`: East/Orange base
      - `#84f49d`: Rich ore zones
      - `#ff7a85`: Monster-tide portals
      - `#e5edf2`: Main lower/mid corridors
      - `#7091ac`: Elevated catwalks / side branches
    Also returns `(json_extra_str, radar_x0_x100, radar_z0_x100, cell_pitch_x100)` for live monster radar alignment!
    """
    b = spec.bounds
    span_x = max(1, b.x2 - b.x1 + 1)
    span_z = max(1, b.z2 - b.z1 + 1)
    # Square pitch covering max(span_x / cols, span_z / rows) so aspect ratio is undistorted
    pitch_blocks = max(math.ceil_div(span_x, cols), math.ceil_div(span_z, rows)) if hasattr(math, "ceil_div") else max((span_x + cols - 1) // cols, (span_z + rows - 1) // rows)
    pitch_blocks = max(3, pitch_blocks)
    cell_pitch_100 = pitch_blocks * 100

    total_w = cols * pitch_blocks
    total_h = rows * pitch_blocks
    cx_mid = (b.x1 + b.x2 + 1) * 0.5
    cz_mid = (b.z1 + b.z2 + 1) * 0.5
    x0 = int(round(cx_mid - total_w * 0.5))
    z0 = int(round(cz_mid - total_h * 0.5))

    rich_set = {(o.pos[0], o.pos[2]) for o in spec.ore_nodes if o.kind == "rich"}
    portal_pts = [
        spec.tide.portal_0.spawn_pos,
        spec.tide.portal_0.exit_pos,
        spec.tide.portal_1.spawn_pos,
        spec.tide.portal_1.exit_pos,
    ]
    mid_y_split = (spec.north_base.spawn_block[1] + spec.east_base.spawn_block[1]) // 2 + 4

    extra_items: list[dict[str, Any]] = []
    for r in range(rows):
        wz1 = z0 + r * pitch_blocks
        wz2 = wz1 + pitch_blocks - 1
        row_colors: list[str] = []
        for c in range(cols):
            wx1 = x0 + c * pitch_blocks
            wx2 = wx1 + pitch_blocks - 1

            # Priority classification within (wx1..wx2, wz1..wz2)
            has_portal = any(wx1 - 1 <= px <= wx2 + 1 and wz1 - 1 <= pz <= wz2 + 1 for (px, _, pz) in portal_pts)
            has_north = any(
                sb.x1 <= wx2 and sb.x2 >= wx1 and sb.z1 <= wz2 and sb.z2 >= wz1
                for sb in spec.north_base.safe_boxes
            )
            has_east = any(
                sb.x1 <= wx2 and sb.x2 >= wx1 and sb.z1 <= wz2 and sb.z2 >= wz1
                for sb in spec.east_base.safe_boxes
            )
            has_rich = any(wx1 <= ox <= wx2 and wz1 <= oz <= wz2 for (ox, oz) in rich_set)

            if has_portal:
                col = "#ff7a85"
            elif has_north:
                col = "#64e9f1"
            elif has_east:
                col = "#ffbb63"
            elif has_rich:
                col = "#84f49d"
            else:
                has_main = False
                has_upper = False
                for zz in range(max(b.z1 + 1, wz1), min(b.z2 - 1, wz2) + 1):
                    for xx in range(max(b.x1 + 1, wx1), min(b.x2 - 1, wx2) + 1):
                        for yy in range(b.y1 + 1, b.y2 - 1):
                            if grid.get(xx, yy, zz) == "minecraft:air" and grid.get(xx, yy + 1, zz) == "minecraft:air":
                                if is_walkable_support(grid.get(xx, yy - 1, zz)):
                                    if yy >= mid_y_split:
                                        has_upper = True
                                    else:
                                        has_main = True
                if has_upper and not has_main:
                    col = "#7091ac"
                elif has_main:
                    col = "#e5edf2"
                else:
                    col = "#17242e"
            row_colors.append(col)

        # Run-length encode row colors
        cur_c = row_colors[0]
        cur_n = 1
        for col in row_colors[1:]:
            if col == cur_c:
                cur_n += 1
            else:
                extra_items.append({"text": "█" * cur_n, "color": cur_c})
                cur_c = col
                cur_n = 1
        extra_items.append({"text": "█" * cur_n, "color": cur_c})
        if r < rows - 1:
            extra_items.append({"text": "\n"})

    text_obj = {"text": "", "font": "minecraft:uniform", "extra": extra_items}
    json_str = json.dumps(text_obj, ensure_ascii=False, separators=(",", ":"))
    return json_str, x0 * 100 + cell_pitch_100 // 2, z0 * 100 + cell_pitch_100 // 2, cell_pitch_100


def _escape_nbt_double_quoted_json(raw_json: str) -> str:
    return raw_json.replace("\\", "\\\\").replace('"', '\\"')


def _load_or_init_registry(reg_path: str) -> dict[str, Any]:
    if os.path.exists(reg_path):
        with open(reg_path, "r", encoding="utf-8") as f:
            return json.load(f)
    return {
        "random_sentinel": 99,
        "maps": [
            {
                "map_id": 1,
                "slug": "classic",
                "display_name": "怪潮矿井",
                "i18n_key": "minetide.mapmenu.classic",
                "part_count": 2085,
                "builtin": True,
            },
            {
                "map_id": 2,
                "slug": "shaft",
                "display_name": "双路矿井",
                "i18n_key": "minetide.mapmenu.shaft",
                "part_count": 1899,
                "builtin": True,
            },
        ],
    }


def _copy_classic_template_tree(src_dir: str, dst_dir: str, skip_prefixes: tuple[str, ...] = ()) -> None:
    """Copies small shared baseline functions (like lobby/match/shop subfunctions) from `maps/classic` before overriding map-specific ones."""
    for root, _, files in os.walk(src_dir):
        for fn in files:
            if not fn.endswith(".mcfunction"):
                continue
            fp = os.path.join(root, fn)
            rel = os.path.relpath(fp, src_dir).replace("\\", "/")
            if any(rel.startswith(p) for p in skip_prefixes):
                continue
            out_fp = os.path.join(dst_dir, rel.replace("/", os.sep))
            with open(fp, "r", encoding="utf-8") as f:
                txt = f.read()
            # Upgrade legacy arena selector inside copied lobby/arena helpers
            txt = txt.replace("x=0,y=64,z=0,dx=127,dy=63,dz=127", "x=-32,y=32,z=-32,dx=191,dy=94,dz=191")
            txt = txt.replace("x=0,y=32,z=0,dx=127,dy=79,dz=127", ARENA_SEL_FULL)
            _write_lf(out_fp, txt)


def _emit_screen_for_base(
    base: BaseStationSpec,
    board_tag: str,
    minimap_json: str,
) -> tuple[list[str], list[float], list[float], str]:
    """
    Generates `mtnpc:maps/<slug>/screen/<wing>.mcfunction` AND returns `(lines, radar_u_coords_24, radar_y_coords_21, radar_pin_mcfunction)`
    supporting ANY cardinal wall orientation (`north`, `south`, `east`, `west`)!
    """
    wing = base.wing
    ax, ay, az = base.screen_wall.anchor_block
    facing = base.screen_wall.facing

    # Fixed canonical MineTide screen entity UUIDs so `mtnpc:screen/bank_north`, `bank_east`, `idle_*`, `wave_*_dual` update them directly!
    if wing == "north":
        uuids = {
            "map_title": ("bb33964d-117d-5730-80cf-0c9423c7cff5", "[I;-1154247091,293426992,-2133914476,600297461]"),
            "map_body": ("f896f774-ddd7-5e9d-8f56-fbee1e7e285b", "[I;-124323980,-573088099,-1890124818,511584347]"),
            "legend": ("337dce37-8dd4-5847-b777-68be0e0c3402", "[I;863882807,-1915463609,-1216911170,235680770]"),
            "wave_title": ("62747acf-b213-5c98-a2ae-6f541f5530c5", "[I;1651800783,-1307353960,-1565626540,525676741]"),
            "wave_body": ("0096c4ae-0907-5a60-8c47-eafced139fb5", "[I;9880750,151476832,-1941443844,-317481035]"),
            "bank_title": ("4b38580f-ffb7-5aac-8582-2644644e6cf9", "[I;1261983759,-4760916,-2055068092,1682861305]"),
            "bank_body": ("cc806825-650d-5fdc-b418-5f510ddeac46", "[I;-863999963,1695375324,-1273471151,232696902]"),
            "goal_title": ("a3e64bb9-e2b5-57db-b06b-c57bdc8971dc", "[I;-1545188423,-491431973,-1335114373,-594972196]"),
            "goal_body": ("9151f7f7-3a8d-52fb-a7d4-7adfd28fa51f", "[I;-1856899081,982340347,-1479247137,-762338017]"),
        }
        team_title_text = "青队资源库"
        team_title_col = "#64e9f1"
    else:
        uuids = {
            "map_title": ("d2e2de7a-e6b4-5dbb-8fe6-4a591ddd645e", "[I;-756883846,-424387141,-1880733095,501048414]"),
            "map_body": ("56da02a5-c724-53c3-936f-0577d7a7e4b6", "[I;1457128101,-953920573,-1821440649,-676862794]"),
            "legend": ("04858f3c-945b-5433-b0c4-94ef1f6df40b", "[I;75861820,-1805953997,-1329294097,527299595]"),
            "wave_title": ("283c3d6e-5a52-5d2f-835c-f136befbc0d1", "[I;675036526,1515347247,-2091060938,-1090797359]"),
            "wave_body": ("e1ca3abb-f52b-55aa-a11f-80a3316745e9", "[I;-506840389,-181709398,-1591770973,828851689]"),
            "bank_title": ("cc109729-6182-5d07-9ce9-8ea6d4fcecf9", "[I;-871327959,1635933447,-1662415194,-721621767]"),
            "bank_body": ("afa3c75e-3d48-59e0-b2ac-1d850bb0f06b", "[I;-1348221090,1028151776,-1297343099,196145259]"),
            "goal_title": ("94819428-07c8-50c3-955c-f41cd25508d2", "[I;-1803447256,130568387,-1789070308,-766179118]"),
            "goal_body": ("9becd3c5-a39f-5c0b-9646-7b81a7653dbc", "[I;-1678978107,-1549837301,-1773765759,-1486537284]"),
        }
        team_title_text = "橙队资源库"
        team_title_col = "#ffbb63"

    # Compute wall plane & horizontal tangent vector (rightward when looking at the screen)
    # Screen anchor block is at (ax, ay, az); base floor is ay - 2.
    base_y = float(ay)
    if facing == "north":
        # Viewers look SOUTH (+Z) at wall on +Z; display sits slightly in front at az - 0.045, facing NORTH (yaw=180)
        rot_yaw = "180f"
        plane_z = az - 0.045
        pin_z = az - 0.070
        # Looking at wall (+Z), LEFT on screen is +X, RIGHT on screen is -X!
        def pos_xyz(u_off: float, y_off: float) -> str:
            return f"{ax + 0.5 - u_off:.4f} {base_y + y_off:.4f} {plane_z:.4f}"
        map_u_center = ax + 0.5 + 1.413
        u_step = -0.0437
        pin_summon_pos = f"$(u) $(y) {pin_z:.4f}"
    elif facing == "south":
        # Wall on -Z, display at az + 1.045 facing SOUTH (yaw=0); looking NORTH (-Z), LEFT is -X, RIGHT is +X
        rot_yaw = "0f"
        plane_z = az + 1.045
        pin_z = az + 1.070
        def pos_xyz(u_off: float, y_off: float) -> str:
            return f"{ax + 0.5 + u_off:.4f} {base_y + y_off:.4f} {plane_z:.4f}"
        map_u_center = ax + 0.5 - 1.413
        u_step = 0.0437
        pin_summon_pos = f"$(u) $(y) {pin_z:.4f}"
    elif facing == "east":
        # Wall on -X, display at ax + 1.045 facing EAST (yaw=-90); looking WEST (-X), LEFT is +Z, RIGHT is -Z
        rot_yaw = "-90f"
        plane_x = ax + 1.045
        pin_x = ax + 1.070
        def pos_xyz(u_off: float, y_off: float) -> str:
            return f"{plane_x:.4f} {base_y + y_off:.4f} {az + 0.5 - u_off:.4f}"
        map_u_center = az + 0.5 + 1.413
        u_step = -0.0437
        pin_summon_pos = f"{pin_x:.4f} $(y) $(u)"
    else:  # "west"
        # Wall on +X, display at ax - 0.045 facing WEST (yaw=90); looking EAST (+X), LEFT is -Z, RIGHT is +Z
        rot_yaw = "90f"
        plane_x = ax - 0.045
        pin_x = ax - 0.070
        def pos_xyz(u_off: float, y_off: float) -> str:
            return f"{plane_x:.4f} {base_y + y_off:.4f} {az + 0.5 + u_off:.4f}"
        map_u_center = az + 0.5 - 1.413
        u_step = 0.0437
        pin_summon_pos = f"{pin_x:.4f} $(y) $(u)"

    # 24 horizontal u-coordinates for radar columns 0..23 centered around map_u_center
    radar_u = [round(map_u_center + (c - 11.5) * u_step, 5) for c in range(24)]
    radar_y = [round(base_y + 1.37889 - r * 0.0437, 5) for r in range(21)]

    def mk_td(key: str, tag_mid: str, u_off: float, y_off: float, sx: float, sy: float, align: str, raw_json: str) -> str:
        u_str, u_arr = uuids[key]
        esc = _escape_nbt_double_quoted_json(raw_json)
        return (
            f'execute unless entity {u_str} run summon minecraft:text_display {pos_xyz(u_off, y_off)} '
            f'{{UUID:{u_arr},Tags:["mtn.screen","mtn.screen_{wing}","{tag_mid}","{board_tag}"],'
            f'Rotation:[{rot_yaw},0f],Invulnerable:1b,billboard:"fixed",background:0,default_background:0b,'
            f'brightness:{{block:15,sky:15}},line_width:512,alignment:"{align}",view_range:0.75f,'
            f'transformation:{{scale:[{sx:.5f}f,{sy:.5f}f,1f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}},'
            f'text:"{esc}"}}'
        )

    legend_json = json.dumps({
        "text": "",
        "font": "minecraft:uniform",
        "extra": [
            {"text": "青队  ", "color": "#64e9f1"},
            {"text": "橙队  ", "color": "#ffbb63"},
            {"text": "矿厅  ", "color": "#84f49d"},
            {"text": "潮口\n", "color": "#ff7a85"},
            {"text": "主路  ", "color": "#e5edf2"},
            {"text": "支路  ", "color": "#7091ac"},
            {"text": "↑怪潮", "color": "#ffdc51"},
        ],
    }, ensure_ascii=False, separators=(",", ":"))

    lines = [
        f"execute as @e[type=minecraft:text_display,tag=mtn.screen_{wing},tag=!{board_tag}] run kill @s",
        mk_td("map_title", f"mtn.screen_map_title_{wing}", -1.413, 1.7512, 0.7752, 0.7752, "center",
              '{"text":"","font":"minecraft:uniform","extra":[{"text":"战术平面图   ↑北","color":"#e5edf2","bold":true}]}'),
        mk_td("map_body", f"mtn.screen_map_{wing}", -1.413, 0.5352, 0.3496, 0.1748, "center", minimap_json),
        mk_td("legend", f"mtn.screen_legend_{wing}", -1.413, 0.1780, 0.6612, 0.6612, "center", legend_json),
        mk_td("wave_title", f"mtn.screen_wave_title_{wing}", -1.413, -0.1412, 0.7296, 0.7296, "center",
              '{"text":"","font":"minecraft:uniform","extra":[{"text":"怪潮情报","color":"#f7ce8f","bold":true}]}'),
        mk_td("wave_body", f"mtn.screen_wave_{wing}", -1.413, -0.6960, 0.6080, 0.7220, "center",
              '{"text":"","font":"minecraft:uniform","extra":[{"text":"等待怪潮","color":"white"}]}'),
        mk_td("bank_title", f"mtn.screen_bank_title_{wing}", 1.413, 1.7512, 0.7752, 0.7752, "center",
              f'{{"text":"","font":"minecraft:uniform","extra":[{{"text":"{team_title_text}","color":"{team_title_col}","bold":true}}]}}'),
        mk_td("bank_body", f"mtn.screen_bank_{wing}", 1.413, 0.4440, 0.6688, 0.7144, "left",
              '{"text":"","font":"minecraft:uniform","extra":[{"text":"读取队库","color":"white"}]}'),
        mk_td("goal_title", f"mtn.screen_goal_title_{wing}", 1.413, 0.0868, 0.7144, 0.7144, "center",
              '{"text":"","font":"minecraft:uniform","extra":[{"text":"绿宝石进度","color":"#84f49d","bold":true}]}'),
        mk_td("goal_body", f"mtn.screen_goal_{wing}", 1.413, -0.6808, 0.6004, 0.7524, "left",
              '{"text":"","font":"minecraft:uniform","extra":[{"text":"读取进度","color":"white"}]}'),
        f"function mtnpc:screen/bank_{wing} with storage mtnpc:screen values",
        f'execute unless score #phase mtg.match matches 1 run return run data modify entity {uuids["wave_body"][0]} text set value "{{\\"text\\":\\"\\",\\"font\\":\\"minecraft:uniform\\",\\"extra\\":[{{\\"text\\":\\"等待下一局\\",\\"color\\":\\"white\\"}}]}}"',
        f"execute unless score #active mt.wave matches 1 run return run function mtnpc:screen/idle_{wing} with storage mtnpc:screen values",
        f"function mtnpc:screen/wave_{wing}_dual with storage mtnpc:screen values",
    ]

    pin_fn = "\n".join([
        f'$execute unless entity @e[type=minecraft:text_display,tag=mtn.pin_{wing}_$(id),limit=1] run summon minecraft:text_display {pin_summon_pos} {{Tags:["mtn.wave_pin","mtn.pin_{wing}_$(id)"],Rotation:[{rot_yaw},0f],billboard:"fixed",alignment:"center",background:0,shadow:1b,brightness:{{block:15,sky:15}},transformation:{{scale:[0.46360f,0.46360f,1f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}}}',
        f"$execute as @e[type=minecraft:text_display,tag=mtn.pin_{wing}_$(id),limit=1] unless score @s mtn.sys matches $(dir) run data modify entity @s text set from storage mtnpc:radar icons[$(dir)]",
        f"$scoreboard players set @e[type=minecraft:text_display,tag=mtn.pin_{wing}_$(id),limit=1] mtn.sys $(dir)",
        f"$tag @e[type=minecraft:text_display,tag=mtn.pin_{wing}_$(id),limit=1] remove mtn.pin_old",
    ])
    return lines, radar_u, radar_y, pin_fn


def compile_and_install_map(
    grid: VoxelGrid,
    spec: MapSpec,
    server_root: str = r"E:\MC\HMCL\MineTide-Server",
) -> dict[str, Any]:
    """
    End-to-end compilation, verification, flow-field baking, and 4-datapack wiring for `spec`.
    """
    # 1. Physical Enclosure + Gameplay Topology Validation
    val_report: ValidationReport = validate_map(grid, spec)

    # 2. Bake Monster-Tide Room-Graph Flow-Field
    ff: FlowFieldResult = bake_flowfield(grid, spec)

    # 3. Compile 3D VoxelGrid into greedy-meshed `arena/part/*.mcfunction`
    parts = grid.compile_to_parts(include_legacy_air_scrub=True)
    part_count = len(parts)

    dp_root = os.path.join(server_root, "MineTide", "datapacks")
    dp_maps = os.path.join(dp_root, "minetide_maps", "data")
    dp_npcs = os.path.join(dp_root, "minetide_npcs", "data")
    dp_sw = os.path.join(dp_root, "minetide_switchyard", "data")
    slug = spec.slug
    mid = spec.map_id

    # =========================================================================
    # A. `mtgame:maps/<slug>/**` (Arena Parts, Spawns, Ores, Lobby, Custom Hazard)
    # =========================================================================
    mtgame_classic = os.path.join(dp_npcs, "mtgame", "function", "maps", "classic")
    mtgame_dst = os.path.join(dp_npcs, "mtgame", "function", "maps", slug)
    if os.path.exists(mtgame_dst):
        shutil.rmtree(mtgame_dst)
    _copy_classic_template_tree(mtgame_classic, mtgame_dst, skip_prefixes=("arena/part/", "ore/"))

    # Write arena/part/0..P-1
    part_dir = os.path.join(mtgame_dst, "arena", "part")
    os.makedirs(part_dir, exist_ok=True)
    for idx, cmd_list in enumerate(parts):
        _write_lf(os.path.join(part_dir, f"{idx}.mcfunction"), "\n".join(cmd_list))

    _write_lf(os.path.join(mtgame_dst, "arena", "corners.mcfunction"), "scoreboard players add #corners_ok mtg.match 0")
    _write_lf(
        os.path.join(mtgame_dst, "arena", "next.mcfunction"),
        "\n".join([
            f"execute if score #part mtg.match matches {part_count}.. run return run function mtgame:arena/finish",
            "execute store result storage mtgame:reset cursor.part int 1 run scoreboard players get #part mtg.match",
            "function mtgame:arena/dispatch with storage mtgame:reset cursor",
            "scoreboard players add #part mtg.match 1",
            "execute if score #budget mtg.match matches 1.. if score #changed mtg.match matches ..4095 run function mtgame:arena/next",
        ]),
    )
    _write_lf(
        os.path.join(mtgame_dst, "arena", "finish.mcfunction"),
        "\n".join([
            "function mtgate:match/reset",
            "function mtroller:match/reset",
            "function mtgame:arena/corners",
            "function mtgame:ore/reset",
            "function mtgame:arena/clear_arrows",
            f"kill @e[type=minecraft:item,{ARENA_SEL_FULL}]",
            f"kill @e[type=minecraft:experience_orb,{ARENA_SEL_FULL}]",
            f"kill @e[type=minecraft:trident,{ARENA_SEL_FULL}]",
            f"kill @e[type=minecraft:potion,{ARENA_SEL_FULL}]",
            f"kill @e[type=minecraft:area_effect_cloud,{ARENA_SEL_FULL}]",
            f"kill @e[type=minecraft:firework_rocket,{ARENA_SEL_FULL}]",
            "execute as @a[tag=mtg.kitted] at @s run function mtgame:kit/leave",
            "scoreboard players add #round mtg.match 1",
            "execute as @a[tag=mtg.member] run function mtgame:lobby/return",
            "function mtnpc:market/start_round",
            "function mtnpc:market/end_round",
            "scoreboard players set #elapsed mtg.match 0",
            "scoreboard players set #practice mtg.match 0",
            "scoreboard players set #phase mtg.match 0",
            "function mtgame:death/disable",
            "function mtgame:arena/release",
            f'tellraw @a[tag=mtg.member] {{"text":"[{spec.display_name}] 赛场已还原，可选择下一局队伍或切换地图。","color":"yellow"}}',
        ]),
    )
    _write_lf(os.path.join(mtgame_dst, "containers", "load.mcfunction"), "return 0")

    nsx, nsy, nsz = spec.north_base.spawn_block
    esx, esy, esz = spec.east_base.spawn_block
    nyaw = int(round(spec.north_base.spawn_yaw))
    eyaw = int(round(spec.east_base.spawn_yaw))
    _write_lf(
        os.path.join(mtgame_dst, "kit", "teleport.mcfunction"),
        "\n".join([
            f"execute if entity @s[team=mt_north] in minecraft:overworld run tp @s {nsx + 0.5} {nsy} {nsz + 0.5} {nyaw} 0",
            f"execute if entity @s[team=mt_east] in minecraft:overworld run tp @s {esx + 0.5} {esy} {esz + 0.5} {eyaw} 0",
        ]),
    )
    _write_lf(
        os.path.join(mtgame_dst, "kit", "spawn.mcfunction"),
        "\n".join([
            "function mtgame:kit/teleport",
            f"execute if entity @s[team=mt_north] in minecraft:overworld run spawnpoint @s {nsx} {nsy} {nsz} {nyaw}",
            f"execute if entity @s[team=mt_east] in minecraft:overworld run spawnpoint @s {esx} {esy} {esz} {eyaw}",
            "function mtnpc:perks/vitality",
            "execute if entity @s[tag=mtg.asym] run function mtnpc:perks/asym_vitality",
            "effect give @s minecraft:instant_health 1 8 true",
        ]),
    )
    # Spectator preview position (center of arena)
    vcx = (spec.bounds.x1 + spec.bounds.x2) // 2
    vcy = min(spec.bounds.y2 - 4, max(nsy, esy) + 6)
    vcz = (spec.bounds.z1 + spec.bounds.z2) // 2
    _write_lf(
        os.path.join(mtgame_dst, "lobby", "view.mcfunction"),
        "\n".join([
            "effect clear @s minecraft:saturation",
            "gamemode spectator @s",
            f"execute in minecraft:overworld run tp @s {vcx + 0.5} {vcy} {vcz + 0.5} 0 15",
            f'tellraw @s {{"text":"正在预览 [{spec.display_name}]：{spec.subtitle}","color":"aqua"}}',
        ]),
    )

    # Generate Ore Regeneration Subsystem (`ore/{load,reset,restore_pending,start,tick,collect,deliver}`)
    rich_nodes = [o for o in spec.ore_nodes if o.kind == "rich"]
    side_nodes = [o for o in spec.ore_nodes if o.kind == "side"]
    indexed_ores: list[tuple[str, str, str, tuple[int, int, int]]] = []
    for i, o in enumerate(rich_nodes, 1):
        indexed_ores.append((f"#rich{i}", "rich", "emerald", o.pos))
    for i, o in enumerate(side_nodes, 1):
        indexed_ores.append((f"#side{i}", "side", "iron", o.pos))

    ore_load = ["scoreboard objectives add mt.ore dummy", "scoreboard objectives add mt.ore.idle dummy"]
    ore_reset = []
    ore_restore = ["scoreboard players set #pending mt.ore 0"]
    ore_start = []
    ore_tick = []

    for node_id, zone, base_ore, (ox, oy, oz) in indexed_ores:
        ore_load.append(f"execute if score #phase mtg.match matches 1 unless score {node_id} mt.ore = {node_id} mt.ore run scoreboard players set {node_id} mt.ore -1")
        ore_load.append(f"scoreboard players add {node_id} mt.ore.idle 0")
        ore_reset.append(f"scoreboard players set {node_id} mt.ore -6")
        ore_restore.append(f'execute if score {node_id} mt.ore matches -6 in minecraft:overworld positioned {ox} {oy} {oz} if loaded ~ ~ ~ run function mtgame:ore/restore_node {{node:"{node_id}",base:"{base_ore}"}}')
        ore_restore.append(f"execute if score {node_id} mt.ore matches -6 run scoreboard players add #pending mt.ore 1")
        ore_start.append(f"execute store result score {node_id} mt.ore run function mtgame:ore/choose/{zone}")
        ore_tick.extend([
            f'execute if score {node_id} mt.ore matches 0.. run function mtgame:ore/advance {{node:"{node_id}",zone:"{zone}"}}',
            f"execute if score {node_id} mt.ore matches -1 in minecraft:overworld positioned {ox} {oy} {oz} if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set {node_id} mt.ore 0",
            f"execute if score {node_id} mt.ore matches -1 if score {node_id} mt.ore.idle matches ..1799 run scoreboard players add {node_id} mt.ore.idle 1",
            f"execute if score {node_id} mt.ore matches -1 if score {node_id} mt.ore.idle matches 1800.. in minecraft:overworld positioned {ox} {oy} {oz} if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score {node_id} mt.ore run function mtgame:ore/choose/{zone}",
            f'execute if score {node_id} mt.ore matches -5..-2 in minecraft:overworld positioned {ox} {oy} {oz} if loaded ~ ~ ~ run function mtgame:ore/place {{node:"{node_id}"}}',
        ])

    ore_reset.append("function mtgame:ore/restore_pending")
    ore_restore.append("execute if score #pending mt.ore matches 1.. run schedule function mtgame:ore/restore_pending 1s replace")
    ore_start.append("function mtgame:ore/tick")

    b = spec.bounds
    collect_sel = f"x={b.x1},dx={b.x2 - b.x1},y={b.y1},dy={b.y2 - b.y1},z={b.z1},dz={b.z2 - b.z1}"
    ore_collect = [
        'execute if score #phase mtg.match matches 1 as @a[tag=mtg.play,tag=mtg.kitted] if items entity @s weapon.mainhand #minecraft:pickaxes[minecraft:can_break={predicates:[{blocks:"#mtgame:mineable"}]},!minecraft:enchantments~[{enchantments:"mtgame:mine_ore"}]] run item modify entity @s weapon.mainhand {function:"minecraft:set_enchantments",enchantments:{"mtgame:mine_ore":1}}',
        f'execute as @e[type=minecraft:item,{collect_sel},nbt={{Item:{{components:{{"minecraft:custom_data":{{mtg_ore:{{}}}}}}}}}}] run function mtgame:ore/deliver',
    ]
    ore_deliver = [
        "data modify storage mtgame:ore delivery set from entity @s Item",
        'data modify storage mtgame:ore delivery.owner set from entity @s Item.components."minecraft:custom_data".mtg_ore.owner',
        "function mtgame:ore/give with storage mtgame:ore delivery",
        "data remove storage mtgame:ore delivery",
    ]

    _write_lf(os.path.join(mtgame_dst, "ore", "load.mcfunction"), "\n".join(ore_load))
    _write_lf(os.path.join(mtgame_dst, "ore", "reset.mcfunction"), "\n".join(ore_reset))
    _write_lf(os.path.join(mtgame_dst, "ore", "restore_pending.mcfunction"), "\n".join(ore_restore))
    _write_lf(os.path.join(mtgame_dst, "ore", "start.mcfunction"), "\n".join(ore_start))
    _write_lf(os.path.join(mtgame_dst, "ore", "tick.mcfunction"), "\n".join(ore_tick))
    _write_lf(os.path.join(mtgame_dst, "ore", "collect.mcfunction"), "\n".join(ore_collect))
    _write_lf(os.path.join(mtgame_dst, "ore", "deliver.mcfunction"), "\n".join(ore_deliver))

    # Write custom midground hazard extra functions under `mtgame:maps/<slug>/hazard/*`
    if spec.midground_hook:
        for hrel, hcmds in spec.midground_hook.extra_functions.items():
            _write_lf(os.path.join(mtgame_dst, "hazard", f"{hrel}.mcfunction"), "\n".join(hcmds))

    # =========================================================================
    # B. `mtengine:remove_<id>` & `restore_<id>` (Outer Envelope Margin Cleanup)
    # =========================================================================
    # When switching AWAY from this map to a smaller 128x128 map, scrub any blocks outside [0..127, 32..111, 0..127]
    outer_diff = _compute_difference_air_fills(
        spec.bounds.to_aabb(),
        AABB(0, 32, 0, 127, 111, 127),
    )
    rem_lines = [cmd for cmd, _ in outer_diff] or ["scoreboard players add #cleared mt.maps 0"]
    _write_lf(os.path.join(dp_npcs, "mtengine", "function", f"remove_{mid}.mcfunction"), "\n".join(rem_lines))
    _write_lf(os.path.join(dp_npcs, "mtengine", "function", f"restore_{mid}.mcfunction"), "return 0")

    # =========================================================================
    # C. `mtnpc:maps/<slug>/**` (Stations, Anvil Visuals, Auto-Minimap & Radar, Wind Ears)
    # =========================================================================
    mtnpc_classic = os.path.join(dp_npcs, "mtnpc", "function", "maps", "classic")
    mtnpc_dst = os.path.join(dp_npcs, "mtnpc", "function", "maps", slug)
    if os.path.exists(mtnpc_dst):
        shutil.rmtree(mtnpc_dst)
    _copy_classic_template_tree(mtnpc_classic, mtnpc_dst)

    # Stations (4 fixed Villager UUIDs + 6 fixed Interaction UUIDs so `mtnpc:stations/restrict` & `MineTideShop` work seamlessly!)
    nb = spec.north_base
    eb = spec.east_base
    nsm_x, nsm_y, nsm_z = nb.smith_block
    nan_x, nan_y, nan_z = nb.anvil_block
    nsh_x, nsh_y, nsh_z = nb.shop_block
    esm_x, esm_y, esm_z = eb.smith_block
    ean_x, ean_y, ean_z = eb.anvil_block
    esh_x, esh_y, esh_z = eb.shop_block

    stations_lines = [
        "scoreboard players set #pulse mtn.sys 0",
        # North Smith + Click + Anvil Click
        f'execute positioned {nsm_x + 0.5} {nsm_y} {nsm_z + 0.5} if loaded ~ ~ ~ unless block ~ ~-1 ~ minecraft:air unless entity 1e79c17b-39a0-592f-b436-7fbd3d4ce20c run summon minecraft:villager ~ ~ ~ {{UUID:[I;511295867,966809903,-1271496771,1028448780],Tags:["mtn.station","station_north_smith","north_smith","mtn.smith","mtn.ui_only","mtn.localized_name"],Invulnerable:1b,NoGravity:1b,Rotation:[{nb.smith_yaw}f,0f],NoAI:1b,PersistenceRequired:1b,Silent:1b,Team:"mtn.stations",CustomName:"{{\\"text\\":\\"青队铁匠\\",\\"color\\":\\"gold\\",\\"italic\\":false}}",CustomNameVisible:1b,VillagerData:{{"type":"minecraft:plains","profession":"minecraft:weaponsmith","level":6}},Offers:{{Recipes:[]}}}}',
        f"execute positioned {nsm_x + 0.5} {nsm_y} {nsm_z + 0.5} if loaded ~ ~ ~ as 1e79c17b-39a0-592f-b436-7fbd3d4ce20c unless entity @s[distance=..0.08] run tp @s ~ ~ ~ {nb.smith_yaw} 0",
        f"execute positioned {nsm_x + 0.5} {nsm_y} {nsm_z + 0.5} if loaded ~ ~ ~ as 1e79c17b-39a0-592f-b436-7fbd3d4ce20c if data entity @s Offers.Recipes[0] run data modify entity @s Offers.Recipes set value []",
        f'execute positioned {nsm_x + 0.5} {nsm_y} {nsm_z + 0.5} if loaded ~ ~ ~ unless block ~ ~-1 ~ minecraft:air unless entity dd3327fb-bc38-5abc-8b25-9a417aa66236 run summon minecraft:interaction ~ ~ ~ {{UUID:[I;-583849989,-1137157444,-1960469951,2057724470],Tags:["mtn.station","station_north_click","mtn.smith_click","mtn.click_north"],Invulnerable:1b,NoGravity:1b,Rotation:[0f,0f],width:1.05f,height:2.15f,response:1b}}',
        f"execute positioned {nsm_x + 0.5} {nsm_y} {nsm_z + 0.5} if loaded ~ ~ ~ as dd3327fb-bc38-5abc-8b25-9a417aa66236 unless entity @s[distance=..0.08] run tp @s ~ ~ ~ 0 0",
        f'execute positioned {nan_x + 0.5} {nan_y} {nan_z + 0.5} if loaded ~ ~ ~ if block ~ ~ ~ #minecraft:anvil unless entity 38b08f45-ed86-5f8d-89a6-966d289c7aa6 run summon minecraft:interaction ~ ~ ~ {{UUID:[I;951095109,-309960819,-1985571219,681343654],Tags:["mtn.station","station_north_anvil_click","mtn.anvil_click","mtn.click_north"],Invulnerable:1b,NoGravity:1b,Rotation:[0f,0f],width:1.0625f,height:1.0625f,response:1b}}',
        f"execute positioned {nan_x + 0.5} {nan_y} {nan_z + 0.5} if loaded ~ ~ ~ as 38b08f45-ed86-5f8d-89a6-966d289c7aa6 unless entity @s[distance=..0.08] run tp @s ~ ~ ~ 0 0",
        # North Shop + Click
        f'execute positioned {nsh_x + 0.5} {nsh_y} {nsh_z + 0.5} if loaded ~ ~ ~ unless block ~ ~-1 ~ minecraft:air unless entity 015bc070-587b-5434-b31a-e52b0f731368 run summon minecraft:villager ~ ~ ~ {{UUID:[I;22790256,1484477492,-1290083029,259199848],Tags:["mtn.station","station_north_shop","north_shop","mtn.shop","mtn.ui_only","mtn.localized_name"],Invulnerable:1b,NoGravity:1b,Rotation:[{nb.shop_yaw}f,0f],NoAI:1b,PersistenceRequired:1b,Silent:1b,Team:"mtn.stations",CustomName:"{{\\"text\\":\\"青队补给商人\\",\\"color\\":\\"green\\",\\"italic\\":false}}",CustomNameVisible:1b,VillagerData:{{"type":"minecraft:plains","profession":"minecraft:nitwit","level":5}},Offers:{{Recipes:[]}}}}',
        f"execute positioned {nsh_x + 0.5} {nsh_y} {nsh_z + 0.5} if loaded ~ ~ ~ as 015bc070-587b-5434-b31a-e52b0f731368 unless entity @s[distance=..0.08] run tp @s ~ ~ ~ {nb.shop_yaw} 0",
        f"execute positioned {nsh_x + 0.5} {nsh_y} {nsh_z + 0.5} if loaded ~ ~ ~ as 015bc070-587b-5434-b31a-e52b0f731368 if data entity @s Offers.Recipes[0] run data modify entity @s Offers.Recipes set value []",
        f'execute positioned {nsh_x + 0.5} {nsh_y} {nsh_z + 0.5} if loaded ~ ~ ~ unless block ~ ~-1 ~ minecraft:air unless entity d8f7cc8f-d04f-5b5f-a617-42fe1bd56e7f run summon minecraft:interaction ~ ~ ~ {{UUID:[I;-654848881,-800105633,-1508424962,466972287],Tags:["mtn.station","station_north_shop_click","mtn.shop_click","mtn.shop_click_north"],Invulnerable:1b,NoGravity:1b,Rotation:[0f,0f],width:1.05f,height:2.15f,response:1b}}',
        f"execute positioned {nsh_x + 0.5} {nsh_y} {nsh_z + 0.5} if loaded ~ ~ ~ as d8f7cc8f-d04f-5b5f-a617-42fe1bd56e7f unless entity @s[distance=..0.08] run tp @s ~ ~ ~ 0 0",
        # East Smith + Click + Anvil Click
        f'execute positioned {esm_x + 0.5} {esm_y} {esm_z + 0.5} if loaded ~ ~ ~ unless block ~ ~-1 ~ minecraft:air unless entity 3f149254-cba6-5400-803a-b73359e46836 run summon minecraft:villager ~ ~ ~ {{UUID:[I;1058312788,-878291968,-2143635661,1508141110],Tags:["mtn.station","station_east_smith","east_smith","mtn.smith","mtn.ui_only","mtn.localized_name"],Invulnerable:1b,NoGravity:1b,Rotation:[{eb.smith_yaw}f,0f],NoAI:1b,PersistenceRequired:1b,Silent:1b,Team:"mtn.stations",CustomName:"{{\\"text\\":\\"橙队铁匠\\",\\"color\\":\\"gold\\",\\"italic\\":false}}",CustomNameVisible:1b,VillagerData:{{"type":"minecraft:plains","profession":"minecraft:weaponsmith","level":6}},Offers:{{Recipes:[]}}}}',
        f"execute positioned {esm_x + 0.5} {esm_y} {esm_z + 0.5} if loaded ~ ~ ~ as 3f149254-cba6-5400-803a-b73359e46836 unless entity @s[distance=..0.08] run tp @s ~ ~ ~ {eb.smith_yaw} 0",
        f"execute positioned {esm_x + 0.5} {esm_y} {esm_z + 0.5} if loaded ~ ~ ~ as 3f149254-cba6-5400-803a-b73359e46836 if data entity @s Offers.Recipes[0] run data modify entity @s Offers.Recipes set value []",
        f'execute positioned {esm_x + 0.5} {esm_y} {esm_z + 0.5} if loaded ~ ~ ~ unless block ~ ~-1 ~ minecraft:air unless entity f2e9f934-77b1-5dad-9671-d60a8f40f49b run summon minecraft:interaction ~ ~ ~ {{UUID:[I;-219547340,2008112557,-1770924534,-1891568485],Tags:["mtn.station","station_east_click","mtn.smith_click","mtn.click_east"],Invulnerable:1b,NoGravity:1b,Rotation:[0f,0f],width:1.05f,height:2.15f,response:1b}}',
        f"execute positioned {esm_x + 0.5} {esm_y} {esm_z + 0.5} if loaded ~ ~ ~ as f2e9f934-77b1-5dad-9671-d60a8f40f49b unless entity @s[distance=..0.08] run tp @s ~ ~ ~ 0 0",
        f'execute positioned {ean_x + 0.5} {ean_y} {ean_z + 0.5} if loaded ~ ~ ~ if block ~ ~ ~ #minecraft:anvil unless entity aa5457c8-66c4-58c7-bf10-dcfb3fe758e9 run summon minecraft:interaction ~ ~ ~ {{UUID:[I;-1437313080,1724143815,-1089413893,1072126185],Tags:["mtn.station","station_east_anvil_click","mtn.anvil_click","mtn.click_east"],Invulnerable:1b,NoGravity:1b,Rotation:[0f,0f],width:1.0625f,height:1.0625f,response:1b}}',
        f"execute positioned {ean_x + 0.5} {ean_y} {ean_z + 0.5} if loaded ~ ~ ~ as aa5457c8-66c4-58c7-bf10-dcfb3fe758e9 unless entity @s[distance=..0.08] run tp @s ~ ~ ~ 0 0",
        # East Shop + Click
        f'execute positioned {esh_x + 0.5} {esh_y} {esh_z + 0.5} if loaded ~ ~ ~ unless block ~ ~-1 ~ minecraft:air unless entity f049138d-98b7-5e81-8e64-cf4c4cd6636b run summon minecraft:villager ~ ~ ~ {{UUID:[I;-263646323,-1732813183,-1905995956,1289118571],Tags:["mtn.station","station_east_shop","east_shop","mtn.shop","mtn.ui_only","mtn.localized_name"],Invulnerable:1b,NoGravity:1b,Rotation:[{eb.shop_yaw}f,0f],NoAI:1b,PersistenceRequired:1b,Silent:1b,Team:"mtn.stations",CustomName:"{{\\"text\\":\\"橙队补给商人\\",\\"color\\":\\"green\\",\\"italic\\":false}}",CustomNameVisible:1b,VillagerData:{{"type":"minecraft:plains","profession":"minecraft:nitwit","level":5}},Offers:{{Recipes:[]}}}}',
        f"execute positioned {esh_x + 0.5} {esh_y} {esh_z + 0.5} if loaded ~ ~ ~ as f049138d-98b7-5e81-8e64-cf4c4cd6636b unless entity @s[distance=..0.08] run tp @s ~ ~ ~ {eb.shop_yaw} 0",
        f"execute positioned {esh_x + 0.5} {esh_y} {esh_z + 0.5} if loaded ~ ~ ~ as f049138d-98b7-5e81-8e64-cf4c4cd6636b if data entity @s Offers.Recipes[0] run data modify entity @s Offers.Recipes set value []",
        f'execute positioned {esh_x + 0.5} {esh_y} {esh_z + 0.5} if loaded ~ ~ ~ unless block ~ ~-1 ~ minecraft:air unless entity 841e6b32-41a6-5a1f-aaf1-8034bf7923b3 run summon minecraft:interaction ~ ~ ~ {{UUID:[I;-2078381262,1101421087,-1427013580,-1082580045],Tags:["mtn.station","station_east_shop_click","mtn.shop_click","mtn.shop_click_east"],Invulnerable:1b,NoGravity:1b,Rotation:[0f,0f],width:1.05f,height:2.15f,response:1b}}',
        f"execute positioned {esh_x + 0.5} {esh_y} {esh_z + 0.5} if loaded ~ ~ ~ as 841e6b32-41a6-5a1f-aaf1-8034bf7923b3 unless entity @s[distance=..0.08] run tp @s ~ ~ ~ 0 0",
        "function mtnpc:screen/refresh",
    ]
    _write_lf(os.path.join(mtnpc_dst, "stations.mcfunction"), "\n".join(stations_lines))
    _write_lf(os.path.join(mtnpc_dst, "stations", "shelf_north.mcfunction"), "return 0")
    _write_lf(os.path.join(mtnpc_dst, "stations", "shelf_east.mcfunction"), "return 0")

    # Station UI access & forge seat distance checks
    for wing_name, team_id, wing_num, sm_pos, sh_pos in (
        ("north", "mt_north", 1, nb.smith_block, nb.shop_block),
        ("east", "mt_east", 2, eb.smith_block, eb.shop_block),
    ):
        _write_lf(
            os.path.join(mtnpc_dst, "ui", "access", f"forge_{wing_name}.mcfunction"),
            "\n".join([
                "execute unless dimension minecraft:overworld run return 0",
                "execute unless score #phase mtg.match matches 1 run return 0",
                "execute unless entity @s[tag=mtg.kitted] run return 0",
                "execute unless score @s mtg.round = #round mtg.match run return 0",
                "execute if entity @s[gamemode=spectator] run return 0",
                f"execute unless entity @s[team={team_id}] run return 0",
                f"execute positioned {sm_pos[0] + 0.5} {sm_pos[1]} {sm_pos[2] + 0.5} unless entity @s[distance=..6.5] run return 0",
                f"execute positioned {sm_pos[0] + 0.5} {sm_pos[1]} {sm_pos[2] + 0.5} unless entity @e[type=minecraft:villager,tag=station_{wing_name}_smith,distance=..0.5,limit=1] run return 0",
                f"scoreboard players set #wing mtn.sys {wing_num}",
                "return 1",
            ]),
        )
        _write_lf(
            os.path.join(mtnpc_dst, "ui", "access", f"shop_{wing_name}.mcfunction"),
            "\n".join([
                "execute unless dimension minecraft:overworld run return 0",
                "execute unless score #phase mtg.match matches 1 run return 0",
                "execute unless entity @s[tag=mtg.kitted] run return 0",
                "execute unless score @s mtg.round = #round mtg.match run return 0",
                "execute if entity @s[gamemode=spectator] run return 0",
                f"execute unless entity @s[team={team_id}] run return 0",
                f"execute positioned {sh_pos[0] + 0.5} {sh_pos[1]} {sh_pos[2] + 0.5} unless entity @s[distance=..6.5] run return 0",
                f"execute positioned {sh_pos[0] + 0.5} {sh_pos[1]} {sh_pos[2] + 0.5} unless entity @e[type=minecraft:villager,tag=station_{wing_name}_shop,distance=..0.5,limit=1] run return 0",
                f"scoreboard players set #wing mtn.sys {wing_num}",
                "return 1",
            ]),
        )
        _write_lf(
            os.path.join(mtnpc_dst, "forge", f"refresh_{wing_name}.mcfunction"),
            "\n".join([
                "execute if score @s mtn.time matches ..0 unless dimension minecraft:overworld run return 0",
                f"execute if score @s mtn.time matches ..0 positioned {sm_pos[0] + 0.5} {sm_pos[1]} {sm_pos[2] + 0.5} unless entity @s[distance=..6.5] run return 0",
                "scoreboard players set #present mtn.sys 1",
                f"scoreboard players operation #{wing_name}_left mtn.sys = @s mtn.time",
                f"scoreboard players operation #{wing_name}_rate mtn.sys = @s mtn.rate",
                f"execute if score @s mtn.time matches -1 run scoreboard players set #{wing_name}_state mtn.sys 1",
                f"execute if score @s mtn.time matches 1.. run scoreboard players set #{wing_name}_state mtn.sys 2",
                f"execute if score @s mtn.time matches 0 run scoreboard players set #{wing_name}_state mtn.sys 3",
            ]),
        )

    # Anvil hammer/item/label visual spawns positioned cleanly above each base's anvil!
    _write_lf(
        os.path.join(mtnpc_dst, "visual", "north", "spawn_hammer.mcfunction"),
        "\n".join([
            f'summon minecraft:item_display {nan_x + 0.80:.2f} {nan_y + 1.00:.2f} {nan_z + 0.24:.2f} {{UUID:[I;-1258364377,76894999,-1964247165,-790534337],Tags:["mtn.visual.north","mtn.visual.north.hammer"],NoGravity:1b,Invulnerable:1b,shadow_radius:0f,item_display:"fixed",item:{{id:"minecraft:mace",count:1}},transformation:{{translation:[0.00000f,0.66000f,0.00000f],scale:[0.60000f,0.60000f,0.60000f],left_rotation:[0.00000f,0.00000f,0.00000f,1.00000f],right_rotation:[-0.21644f,-0.00000f,-0.00000f,0.97630f]}}}}',
            "scoreboard players reset b4fee227-0495-5317-8aeb-f783d0e1673f mtn.sys",
        ]),
    )
    _write_lf(
        os.path.join(mtnpc_dst, "visual", "north", "spawn_item.mcfunction"),
        "\n".join([
            f'summon minecraft:item_display {nan_x + 0.50:.2f} {nan_y + 1.075:.3f} {nan_z + 0.50:.2f} {{UUID:[I;2032675000,74798553,-2114938144,-1710965285],Tags:["mtn.visual.north","mtn.visual.north.item"],NoGravity:1b,Invulnerable:1b,shadow_radius:0f,item_display:"fixed",transformation:{{translation:[0.0f,0.0f,0.0f],scale:[0.5f,0.5f,0.5f],left_rotation:[0.70710677f,0.0f,0.0f,0.70710677f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}}}',
            "scoreboard players reset 792820b8-0475-5b79-81f0-c2009a04da7b mtn.sys",
        ]),
    )
    _write_lf(
        os.path.join(mtnpc_dst, "visual", "north", "spawn_label.mcfunction"),
        "\n".join([
            f'summon minecraft:text_display {nsm_x + 0.50:.2f} {nsm_y + 2.67:.2f} {nsm_z + 0.50:.2f} {{UUID:[I;-1061316861,1146576030,-1618264256,2031816881],Tags:["mtn.visual.north","mtn.visual.north.label"],NoGravity:1b,Invulnerable:1b,billboard:"center",alignment:"center",background:1073741824,line_width:180,shadow:1b,text:"{{\\"text\\":\\"\\"}}"}}',
            "scoreboard players reset c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys",
        ]),
    )
    _write_lf(
        os.path.join(mtnpc_dst, "visual", "east", "spawn_hammer.mcfunction"),
        "\n".join([
            f'summon minecraft:item_display {ean_x + 0.80:.2f} {ean_y + 1.00:.2f} {ean_z + 0.24:.2f} {{UUID:[I;1416985010,-1287825016,-1656200047,-659210270],Tags:["mtn.visual.east","mtn.visual.east.hammer"],NoGravity:1b,Invulnerable:1b,shadow_radius:0f,item_display:"fixed",item:{{id:"minecraft:mace",count:1}},transformation:{{translation:[0.00000f,0.66000f,0.00000f],scale:[0.60000f,0.60000f,0.60000f],left_rotation:[0.00000f,0.00000f,0.00000f,1.00000f],right_rotation:[-0.21644f,-0.00000f,-0.00000f,0.97630f]}}}}',
            "scoreboard players reset 547579b2-b33d-5988-9d48-6491d8b53fe2 mtn.sys",
        ]),
    )
    _write_lf(
        os.path.join(mtnpc_dst, "visual", "east", "spawn_item.mcfunction"),
        "\n".join([
            f'summon minecraft:item_display {ean_x + 0.50:.2f} {ean_y + 1.075:.3f} {ean_z + 0.50:.2f} {{UUID:[I;-51730959,-227780824,-1165787374,-240924616],Tags:["mtn.visual.east","mtn.visual.east.item"],NoGravity:1b,Invulnerable:1b,shadow_radius:0f,item_display:"fixed",transformation:{{translation:[0.0f,0.0f,0.0f],scale:[0.5f,0.5f,0.5f],left_rotation:[0.70710677f,0.0f,0.0f,0.70710677f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}}}',
            "scoreboard players reset fcea99f1-f26c-5898-ba83-3b22f1a3ac38 mtn.sys",
        ]),
    )
    _write_lf(
        os.path.join(mtnpc_dst, "visual", "east", "spawn_label.mcfunction"),
        "\n".join([
            f'summon minecraft:text_display {esm_x + 0.50:.2f} {esm_y + 2.67:.2f} {esm_z + 0.50:.2f} {{UUID:[I;-518193955,-168601673,-1178954663,-1835997457],Tags:["mtn.visual.east","mtn.visual.east.label"],NoGravity:1b,Invulnerable:1b,billboard:"center",alignment:"center",background:1073741824,line_width:180,shadow:1b,text:"{{\\"text\\":\\"\\"}}"}}',
            "scoreboard players reset e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys",
        ]),
    )

    # Auto-render 24x21 Unicode mini-map & live calibrated radar screens!
    minimap_json, rx0_100, rz0_100, pitch_100 = render_unicode_minimap_json(grid, spec)
    board_tag = f"mtn.{slug}_board"
    n_scr_lines, n_radar_u, n_radar_y, n_pin_fn = _emit_screen_for_base(nb, board_tag, minimap_json)
    e_scr_lines, e_radar_u, e_radar_y, e_pin_fn = _emit_screen_for_base(eb, board_tag, minimap_json)

    # If East base screen sits at a different Y than North base screen, apply translation Y delta to East pins
    dy_pin = float(eb.screen_wall.anchor_block[1] - nb.screen_wall.anchor_block[1])
    if abs(dy_pin) > 1e-4:
        e_pin_fn = e_pin_fn.replace("translation:[0f,0f,0f]", f"translation:[0f,{dy_pin:.4f}f,0f]")

    _write_lf(os.path.join(mtnpc_dst, "screen", "north.mcfunction"), "\n".join(n_scr_lines))
    _write_lf(os.path.join(mtnpc_dst, "screen", "east.mcfunction"), "\n".join(e_scr_lines))

    ns_ax, ns_ay, ns_az = nb.screen_wall.anchor_block
    es_ax, es_ay, es_az = eb.screen_wall.anchor_block
    _write_lf(
        os.path.join(mtnpc_dst, "screen", "refresh.mcfunction"),
        "\n".join([
            "scoreboard players set #screen_s mtn.sys 0",
            "execute if score #wait mt.wave matches 1.. run function mtnpc:screen/seconds",
            "execute store result storage mtnpc:screen values.wait int 1 run scoreboard players get #screen_s mtn.sys",
            "execute store result storage mtnpc:screen values.goal int 1 run scoreboard players get #goal mtg.match",
            "execute store result storage mtnpc:screen values.round int 1 run scoreboard players get #round mt.wave",
            "execute store result storage mtnpc:screen values.alive int 1 run scoreboard players get #alive mt.wave",
            "execute store result storage mtnpc:screen values.pending int 1 run scoreboard players get #pending mt.wave",
            "execute store result storage mtnpc:screen values.north_iron int 1 run scoreboard players get #north mtn.iron",
            "execute store result storage mtnpc:screen values.north_gold int 1 run scoreboard players get #north mtn.gold",
            "execute store result storage mtnpc:screen values.north_diamond int 1 run scoreboard players get #north mtn.diamond",
            "execute store result storage mtnpc:screen values.north_emerald int 1 run scoreboard players get #north mtn.emerald",
            "execute store result storage mtnpc:screen values.east_iron int 1 run scoreboard players get #east mtn.iron",
            "execute store result storage mtnpc:screen values.east_gold int 1 run scoreboard players get #east mtn.gold",
            "execute store result storage mtnpc:screen values.east_diamond int 1 run scoreboard players get #east mtn.diamond",
            "execute store result storage mtnpc:screen values.east_emerald int 1 run scoreboard players get #east mtn.emerald",
            f"execute if loaded {ns_ax} {ns_ay} {ns_az} if block {ns_ax} {ns_ay} {ns_az} minecraft:black_concrete run function mtnpc:screen/north",
            f"execute if loaded {ns_ax} {ns_ay} {ns_az} unless block {ns_ax} {ns_ay} {ns_az} minecraft:black_concrete run kill @e[type=minecraft:text_display,tag=mtn.screen_north]",
            f"execute if loaded {es_ax} {es_ay} {es_az} if block {es_ax} {es_ay} {es_az} minecraft:black_concrete run function mtnpc:screen/east",
            f"execute if loaded {es_ax} {es_ay} {es_az} unless block {es_ax} {es_ay} {es_az} minecraft:black_concrete run kill @e[type=minecraft:text_display,tag=mtn.screen_east]",
        ]),
    )

    grid_nbt = json.dumps({"north": n_radar_u, "east": e_radar_u, "y": n_radar_y}, separators=(",", ":"))
    _write_lf(
        os.path.join(mtnpc_dst, "screen", "radar", "load.mcfunction"),
        "\n".join([
            "scoreboard objectives add mtn.radarX dummy",
            "scoreboard objectives add mtn.radarZ dummy",
            f"scoreboard players set #cell_pitch mtn.sys {pitch_100}",
            "scoreboard players set #width mtn.sys 24",
            f"scoreboard players set #pair_pitch mtn.sys {pitch_100 * 2}",
            "scoreboard players set #negative mtn.sys -1",
            f"data modify storage mtnpc:radar grid set value {grid_nbt}",
            'data modify storage mtnpc:radar icons set value ["{\\"text\\": \\"↑\\", \\"font\\": \\"minecraft:uniform\\", \\"color\\": \\"#ffdc51\\"}", "{\\"text\\": \\"↗\\", \\"font\\": \\"minecraft:uniform\\", \\"color\\": \\"#ffdc51\\"}", "{\\"text\\": \\"→\\", \\"font\\": \\"minecraft:uniform\\", \\"color\\": \\"#ffdc51\\"}", "{\\"text\\": \\"↘\\", \\"font\\": \\"minecraft:uniform\\", \\"color\\": \\"#ffdc51\\"}", "{\\"text\\": \\"↓\\", \\"font\\": \\"minecraft:uniform\\", \\"color\\": \\"#ffdc51\\"}", "{\\"text\\": \\"↙\\", \\"font\\": \\"minecraft:uniform\\", \\"color\\": \\"#ffdc51\\"}", "{\\"text\\": \\"←\\", \\"font\\": \\"minecraft:uniform\\", \\"color\\": \\"#ffdc51\\"}", "{\\"text\\": \\"↖\\", \\"font\\": \\"minecraft:uniform\\", \\"color\\": \\"#ffdc51\\"}", "{\\"text\\": \\"●\\", \\"font\\": \\"minecraft:uniform\\", \\"color\\": \\"#ffdc51\\"}"]',
            "schedule function mtnpc:screen/radar/refresh 1t replace",
        ]),
    )
    half_pitch = pitch_100 // 2
    rx_shift_cmd = (
        f"scoreboard players remove #x mtn.sys {rx0_100}"
        if rx0_100 >= 0
        else f"scoreboard players add #x mtn.sys {-rx0_100}"
    )
    rz_shift_cmd = (
        f"scoreboard players remove #z mtn.sys {rz0_100}"
        if rz0_100 >= 0
        else f"scoreboard players add #z mtn.sys {-rz0_100}"
    )
    _write_lf(
        os.path.join(mtnpc_dst, "screen", "radar", "sample.mcfunction"),
        "\n".join([
            "execute store result score #pos mtn.sys run data get entity @s Pos[0] 100",
            "scoreboard players operation #dx mtn.sys = #pos mtn.sys",
            "execute if score @s mtn.radarX = @s mtn.radarX run scoreboard players operation #dx mtn.sys -= @s mtn.radarX",
            "execute unless score @s mtn.radarX = @s mtn.radarX store result score #dx mtn.sys run data get entity @s Motion[0] 500",
            "scoreboard players operation @s mtn.radarX = #pos mtn.sys",
            "scoreboard players operation #x mtn.sys = #pos mtn.sys",
            rx_shift_cmd,
            f"scoreboard players add #x mtn.sys {half_pitch}",
            "scoreboard players operation #x mtn.sys /= #cell_pitch mtn.sys",
            "execute if score #x mtn.sys matches ..-1 run scoreboard players set #x mtn.sys 0",
            "execute if score #x mtn.sys matches 24.. run scoreboard players set #x mtn.sys 23",
            "execute store result storage mtnpc:radar cell.x int 1 run scoreboard players get #x mtn.sys",
            "execute store result score #pos mtn.sys run data get entity @s Pos[2] 100",
            "scoreboard players operation #dz mtn.sys = #pos mtn.sys",
            "execute if score @s mtn.radarZ = @s mtn.radarZ run scoreboard players operation #dz mtn.sys -= @s mtn.radarZ",
            "execute unless score @s mtn.radarZ = @s mtn.radarZ store result score #dz mtn.sys run data get entity @s Motion[2] 500",
            "scoreboard players operation @s mtn.radarZ = #pos mtn.sys",
            "scoreboard players operation #z mtn.sys = #pos mtn.sys",
            rz_shift_cmd,
            f"scoreboard players add #z mtn.sys {half_pitch}",
            "scoreboard players operation #z mtn.sys /= #cell_pitch mtn.sys",
            "execute if score #z mtn.sys matches ..-1 run scoreboard players set #z mtn.sys 0",
            "execute if score #z mtn.sys matches 21.. run scoreboard players set #z mtn.sys 20",
            "execute store result storage mtnpc:radar cell.z int 1 run scoreboard players get #z mtn.sys",
            "scoreboard players operation #cell mtn.sys = #z mtn.sys",
            "scoreboard players operation #cell mtn.sys *= #width mtn.sys",
            "scoreboard players operation #cell mtn.sys += #x mtn.sys",
            "execute store result storage mtnpc:radar cell.id int 1 run scoreboard players get #cell mtn.sys",
            "function mtnpc:screen/radar/add with storage mtnpc:radar cell",
        ]),
    )
    _write_lf(os.path.join(mtnpc_dst, "screen", "radar", "north.mcfunction"), n_pin_fn)
    _write_lf(os.path.join(mtnpc_dst, "screen", "radar", "east.mcfunction"), e_pin_fn)

    # Wind-Charge Allay listeners (`mtnpc:maps/<slug>/wind/{load,service}`) for remote gate switching!
    wind_targets_dict: dict[str, dict[str, str]] = {}
    wind_service_lines = ["scoreboard players set #service mtn.wind_used 20"]
    for g in spec.gates:
        for pnl in g.panels:
            lx, ly, lz = pnl.lodestone_pos
            key_coord = f"{lx + 0.5} {ly + 0.5} {lz + 0.5}"
            wind_targets_dict[key_coord] = {
                "action": f"mtgate:maps/{slug}/ctrl/{g.gate_id}/use",
                "block": "minecraft:lodestone",
            }
            u_str, u_arr = _det_uuid(f"wind_ear:{slug}:{pnl.panel_id}")
            # Summon invisible silenced vibration-listener Allay within 4 blocks below/at lodestone
            ay = max(spec.bounds.y1 + 1, ly - 2)
            wind_service_lines.append(
                f'execute if loaded {lx} {ly} {lz} unless entity {u_str} run summon minecraft:allay {lx + 0.5} {ay} {lz + 0.5} '
                f'{{UUID:{u_arr},Tags:["mtn.wind_ear"],Invulnerable:1b,NoGravity:1b,NoAI:0b,Silent:1b,PersistenceRequired:1b,'
                f'active_effects:[{{id:"minecraft:invisibility",amplifier:0,duration:-1,ambient:1b,show_particles:0b,show_icon:0b}}]}}'
            )
    if spec.midground_hook and spec.midground_hook.extra_wind_targets:
        for (lx, ly, lz), action_fn, pslug in spec.midground_hook.extra_wind_targets:
            key_coord = f"{lx + 0.5} {ly + 0.5} {lz + 0.5}"
            wind_targets_dict[key_coord] = {
                "action": action_fn,
                "block": "minecraft:lodestone",
            }
            u_str, u_arr = _det_uuid(f"wind_ear:{slug}:extra:{pslug}")
            ay = max(spec.bounds.y1 + 1, ly - 2)
            wind_service_lines.append(
                f'execute if loaded {lx} {ly} {lz} unless entity {u_str} run summon minecraft:allay {lx + 0.5} {ay} {lz + 0.5} '
                f'{{UUID:{u_arr},Tags:["mtn.wind_ear"],Invulnerable:1b,NoGravity:1b,NoAI:0b,Silent:1b,PersistenceRequired:1b,'
                f'active_effects:[{{id:"minecraft:invisibility",amplifier:0,duration:-1,ambient:1b,show_particles:0b,show_icon:0b}}]}}'
            )
    wind_service_lines.extend([
        "execute as @e[type=minecraft:allay,tag=mtn.wind_ear,tag=mtn.wind_asleep] run data merge entity @s {NoAI:0b}",
        "tag @e[type=minecraft:allay,tag=mtn.wind_ear,tag=mtn.wind_asleep] remove mtn.wind_asleep",
    ])
    _write_lf(
        os.path.join(mtnpc_dst, "wind", "load.mcfunction"),
        "\n".join([
            "scoreboard objectives add mtn.wind_used minecraft.used:minecraft.wind_charge",
            f"data modify storage mtnpc:wind_targets blocks set value {json.dumps(wind_targets_dict, separators=(',', ':'))}",
            "data modify storage mtnpc:wind flying set value []",
            "scoreboard players set #service mtn.wind_used 0",
            "scoreboard players set #awake mtn.wind_used 1",
        ]),
    )
    _write_lf(os.path.join(mtnpc_dst, "wind", "service.mcfunction"), "\n".join(wind_service_lines))

    # =========================================================================
    # D. `mtgate:maps/<slug>/**` (Dynamic Switchyard Choke Gates + Panels + Wind Targets)
    # =========================================================================
    mtgate_shaft = os.path.join(dp_sw, "mtgate", "function", "maps", "shaft")
    mtgate_dst = os.path.join(dp_sw, "mtgate", "function", "maps", slug)
    if os.path.exists(mtgate_dst):
        shutil.rmtree(mtgate_dst)
    _copy_classic_template_tree(mtgate_shaft, mtgate_dst)

    gate_by_id: dict[str, GateSpec] = {g.gate_id: g for g in spec.gates}
    init_lines = [
        "scoreboard players set #open_mask mt.gate 0",
        "scoreboard players add #gate_epoch mt.gate 1",
    ]
    mask_lines = ["scoreboard players set #open_mask mt.gate 0"]
    service_lines = [
        "scoreboard players set #pulse mtg.sys 0",
        "scoreboard players set #site mtg.sys 1",
    ]
    work_tick_lines = [
        "execute if score @s mtn.recall matches 1.. run return run function mtgate:work/cancel",
        "execute unless function mtgate:work/eligible run return run function mtgate:work/cancel",
        "execute unless score @s mtg.beat = #clock mtg.sys run return run function mtgate:work/cancel",
        "scoreboard players add @s mtg.beat 1",
    ]
    status_lines = ["scoreboard players set @s mt.status 0"]
    status_tellraw_parts: list[Any] = [""]

    panel_seq_num = 0
    for g in sorted(spec.gates, key=lambda x: x.bit_index):
        gid = g.gate_id
        svar = f"#{slug}_{gid}"
        bit_w = 1 << g.bit_index
        init_val = 1 if g.initial_open else 0
        init_lines.append(f"scoreboard players set {svar} mt.gate {init_val}")
        init_lines.append(f"scoreboard players set {svar} mtg.rev 0")
        if g.initial_open:
            init_lines.append(f"scoreboard players add #open_mask mt.gate {bit_w}")
        init_lines.append(
            f"execute if loaded {g.barrier_box.x1} {g.barrier_box.y1} {g.barrier_box.z1} run function mtgate:maps/{slug}/ctrl/{gid}/{'open' if g.initial_open else 'closed'}"
        )
        mask_lines.append(f"execute if score {svar} mt.gate matches 1 run scoreboard players add #open_mask mt.gate {bit_w}")

        gb = g.barrier_box
        cbase = base_block_id(g.closed_block)
        lfb_base = base_block_id(g.linked_floor_block)
        floor_boxes: list[AABB] = ([gb] if g.gate_kind == "floor" else []) + list(g.linked_floor_boxes)
        service_lines.append(
            f"execute if loaded {gb.x1} {gb.y1} {gb.z1} if loaded {gb.x2} {gb.y2} {gb.z2} if score {svar} mt.gate matches 1 unless block {gb.x1} {gb.y1} {gb.z1} minecraft:air run function mtgate:maps/{slug}/ctrl/{gid}/open"
        )
        service_lines.append(
            f"execute if loaded {gb.x1} {gb.y1} {gb.z1} if loaded {gb.x2} {gb.y2} {gb.z2} unless score {svar} mt.gate matches 1 unless block {gb.x1} {gb.y1} {gb.z1} {cbase} run function mtgate:maps/{slug}/ctrl/{gid}/closed"
        )
        for fb in g.linked_floor_boxes:
            service_lines.append(
                f"execute if loaded {fb.x1} {fb.y1} {fb.z1} if loaded {fb.x2} {fb.y2} {fb.z2} if score {svar} mt.gate matches 1 unless block {fb.x1} {fb.y1} {fb.z1} minecraft:air run function mtgate:maps/{slug}/ctrl/{gid}/open"
            )
            service_lines.append(
                f"execute if loaded {fb.x1} {fb.y1} {fb.z1} if loaded {fb.x2} {fb.y2} {fb.z2} unless score {svar} mt.gate matches 1 unless block {fb.x1} {fb.y1} {fb.z1} {lfb_base} run function mtgate:maps/{slug}/ctrl/{gid}/closed"
            )

        # Open / Closed / Crush / Set_0 / Set_1 / Flip / Use / Use_lever functions
        open_cmds = [f"fill {gb.x1} {gb.y1} {gb.z1} {gb.x2} {gb.y2} {gb.z2} minecraft:air"]
        closed_cmds = [f"fill {gb.x1} {gb.y1} {gb.z1} {gb.x2} {gb.y2} {gb.z2} {g.closed_block}"]
        for fb in g.linked_floor_boxes:
            open_cmds.append(f"fill {fb.x1} {fb.y1} {fb.z1} {fb.x2} {fb.y2} {fb.z2} minecraft:air")
            closed_cmds.append(f"fill {fb.x1} {fb.y1} {fb.z1} {fb.x2} {fb.y2} {fb.z2} {g.linked_floor_block}")
        for fb in floor_boxes:
            fcx, fcy, fcz = fb.center
            sx_p = max(0.5, fb.dx * 0.4)
            sz_p = max(0.5, fb.dz * 0.4)
            open_cmds.append(
                f"execute in minecraft:overworld positioned {fcx:.1f} {fcy:.1f} {fcz:.1f} run playsound minecraft:block.copper_trapdoor.open block @a[distance=..34] ~ ~ ~ 1.0 0.85"
            )
            open_cmds.append(
                f"execute in minecraft:overworld run particle minecraft:campfire_cosy_smoke {fcx:.1f} {fcy:.1f} {fcz:.1f} {sx_p:.1f} 0.3 {sz_p:.1f} 0.03 24 force"
            )
        for pnl in g.panels:
            bx, by, bz = pnl.bulb_pos
            open_cmds.append(f"setblock {bx} {by} {bz} minecraft:waxed_copper_bulb[lit=true,powered=false]")
            closed_cmds.append(f"setblock {bx} {by} {bz} minecraft:waxed_copper_bulb[lit=false,powered=false]")

        crush_cmds: list[str] = []
        if g.gate_kind == "vertical":
            crush_sel = f"x={gb.x1},y={gb.y1},z={gb.z1},dx={gb.dx},dy={gb.dy},dz={gb.dz}"
            crush_cmds.extend([
                "function mtach:gate/operator",
                "function mtach:gate/clear_counts",
                f"execute as @e[type=#mttide:runners,tag=mt_tide,{crush_sel}] at @s run function mttide:loot/crush",
                f"kill @e[type=#mtgate:monsters,tag=!mt_tide,tag=!mtn.station,tag=!mtg.guard,nbt=!{{Invulnerable:1b}},{crush_sel}]",
                f"execute as @a[gamemode=!spectator,{crush_sel}] run function mtach:gate/kill_player",
                "execute if score #gate_owned mtg.sys matches 1 run function mtach:gate/finish",
            ])
        for fb in floor_boxes:
            # Anti-suffocation horizontal copper-grate shear: 8.0 HP (4 hearts) + slap downward out of floor layer!
            fsel = f"x={fb.x1},y={fb.y1 - 1},z={fb.z1},dx={fb.dx},dy={fb.dy + 1},dz={fb.dz}"
            fcx, fcy, fcz = fb.center
            crush_cmds.extend([
                f"execute in minecraft:overworld as @a[gamemode=!spectator,{fsel}] at @s run damage @s 8.0 minecraft:generic",
                f"execute in minecraft:overworld as @a[gamemode=!spectator,{fsel}] at @s run playsound minecraft:block.anvil.land block @a[distance=..28] ~ ~ ~ 0.85 0.7",
                f"execute in minecraft:overworld as @a[gamemode=!spectator,{fsel}] at @s run tp @s ~ {fb.y1 - 2} ~",
                f"execute in minecraft:overworld positioned {fcx:.1f} {fcy:.1f} {fcz:.1f} run playsound minecraft:block.copper_trapdoor.close block @a[distance=..34] ~ ~ ~ 1.0 0.75",
            ])
        cx_snd, cy_snd, cz_snd = gb.center
        interlock_cmds = []
        if g.interlock_peer and g.interlock_peer in gate_by_id:
            peer = gate_by_id[g.interlock_peer]
            psvar = f"#{slug}_{peer.gate_id}"
            interlock_cmds.append(f"execute if score {psvar} mt.gate matches 1 run function mtgate:maps/{slug}/ctrl/{peer.gate_id}/interlock_close")

        gdir = os.path.join(mtgate_dst, "ctrl", gid)
        _write_lf(os.path.join(gdir, "open.mcfunction"), "\n".join(open_cmds))
        _write_lf(os.path.join(gdir, "closed.mcfunction"), "\n".join(closed_cmds))
        _write_lf(os.path.join(gdir, "crush.mcfunction"), "\n".join(crush_cmds))
        _write_lf(
            os.path.join(gdir, "interlock_close.mcfunction"),
            "\n".join([
                f"scoreboard players set {svar} mt.gate 0",
                f"scoreboard players remove #open_mask mt.gate {bit_w}",
                f"function mtgate:maps/{slug}/ctrl/{gid}/crush",
                f"function mtgate:maps/{slug}/ctrl/{gid}/closed",
                f"execute positioned {cx_snd:.1f} {cy_snd:.1f} {cz_snd:.1f} run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75",
            ]),
        )
        if g.mutual_interlock and g.interlock_peer and g.interlock_peer in gate_by_id:
            set_0_lines = [
                f"execute unless score {svar} mt.gate matches 1 run return 0",
                f"return run function mtgate:maps/{slug}/ctrl/{g.interlock_peer}/set_1",
            ]
        else:
            set_0_lines = [
                f"execute unless score {svar} mt.gate matches 1 run return 0",
                f"scoreboard players set {svar} mt.gate 0",
                f"scoreboard players remove #open_mask mt.gate {bit_w}",
                f"function mtgate:maps/{slug}/ctrl/{gid}/crush",
                f"function mtgate:maps/{slug}/ctrl/{gid}/closed",
                f"execute positioned {cx_snd:.1f} {cy_snd:.1f} {cz_snd:.1f} run playsound minecraft:block.iron_trapdoor.close block @a[distance=..20] ~ ~ ~ 0.75 0.75",
                f"scoreboard players operation {svar} mtg.beat = #clock mtg.sys",
                f"scoreboard players add {svar} mtg.rev 1",
                "scoreboard players add #gate_epoch mt.gate 1",
                "return 1",
            ]
        _write_lf(
            os.path.join(gdir, "set_0.mcfunction"),
            "\n".join(set_0_lines),
        )
        _write_lf(
            os.path.join(gdir, "set_1.mcfunction"),
            "\n".join([
                f"execute if score {svar} mt.gate matches 1 run return 0",
                *interlock_cmds,
                f"scoreboard players set {svar} mt.gate 1",
                f"scoreboard players add #open_mask mt.gate {bit_w}",
                f"function mtgate:maps/{slug}/ctrl/{gid}/open",
                f"execute positioned {cx_snd:.1f} {cy_snd:.1f} {cz_snd:.1f} run playsound minecraft:block.iron_trapdoor.open block @a[distance=..20] ~ ~ ~ 0.75 0.75",
                f"scoreboard players operation {svar} mtg.beat = #clock mtg.sys",
                f"scoreboard players add {svar} mtg.rev 1",
                "scoreboard players add #gate_epoch mt.gate 1",
                "return 1",
            ]),
        )
        _write_lf(
            os.path.join(gdir, "flip.mcfunction"),
            "\n".join([
                f"execute if score {svar} mt.gate matches 1 run return run function mtgate:maps/{slug}/ctrl/{gid}/set_0",
                f"return run function mtgate:maps/{slug}/ctrl/{gid}/set_1",
            ]),
        )
        _write_lf(
            os.path.join(gdir, "use.mcfunction"),
            "\n".join([
                "execute unless function mtgate:work/eligible run return 0",
                "execute if score @s mtn.recall matches 1.. run return 0",
                f"execute if score {svar} mtg.beat = #clock mtg.sys run return 0",
                f"execute unless loaded {gb.x1} {gb.y1} {gb.z1} run return 0",
                f"execute unless loaded {gb.x2} {gb.y2} {gb.z2} run return 0",
                f"return run function mtgate:maps/{slug}/ctrl/{gid}/flip",
            ]),
        )
        _write_lf(
            os.path.join(gdir, "use_lever.mcfunction"),
            "\n".join([
                "execute unless function mtgate:work/eligible run return 0",
                "execute if score @s mtn.recall matches 1.. run return 0",
                f"execute if score {svar} mtg.beat = #clock mtg.sys run return 0",
                f"execute unless loaded {gb.x1} {gb.y1} {gb.z1} run return 0",
                f"execute unless loaded {gb.x2} {gb.y2} {gb.z2} run return 0",
                "execute unless function mtgate:tool/spend run return 0",
                f"return run function mtgate:maps/{slug}/ctrl/{gid}/flip",
            ]),
        )

        status_lines.append(
            f'execute if score {svar} mt.gate matches 0 run data modify storage mtgate:status {gid} set value \'{{"text":"{g.display_code} ✕","color":"gray"}}\''
        )
        status_lines.append(
            f'execute if score {svar} mt.gate matches 1 run data modify storage mtgate:status {gid} set value \'{{"text":"{g.display_code} ✔","color":"green"}}\''
        )
        if len(status_tellraw_parts) > 1:
            status_tellraw_parts.append("   ")
        status_tellraw_parts.append({"nbt": gid, "storage": "mtgate:status", "interpret": True})

        # Panels + Advancements + Bare-hand Work Channeling
        for pnl in g.panels:
            panel_seq_num += 1
            ptag = f"mtgate.panel.{slug}_{pnl.panel_id}"
            ltag = f"mtgate.label.{slug}_{pnl.panel_id}"
            lx, ly, lz = pnl.lodestone_pos
            lblx, lbly, lblz = pnl.label_pos
            lbl_json = _escape_nbt_double_quoted_json(
                json.dumps({"text": f"[{g.display_code}] 磁石闸控", "color": "aqua", "bold": True}, ensure_ascii=False)
            )
            service_lines.append(
                f'execute if loaded {lx} {ly} {lz} positioned {lx + 0.5} {ly - 0.04:.2f} {lz + 0.5} unless entity @e[type=minecraft:interaction,tag={ptag},distance=..0.2] run summon minecraft:interaction ~ ~ ~ {{Tags:["mtgate.panel","{ptag}"],width:1.08f,height:1.08f,response:1b}}'
            )
            service_lines.append(
                f'execute if loaded {lx} {ly} {lz} positioned {lblx:.2f} {lbly:.2f} {lblz:.2f} unless entity @e[type=minecraft:text_display,tag={ltag},distance=..0.3] run summon minecraft:text_display ~ ~ ~ {{Tags:["mtgate.shaft_label","mtgate.dual_label","{ltag}"],billboard:"center",alignment:"center",background:1073741824,brightness:{{block:15,sky:15}},transformation:{{scale:[0.55f,0.55f,0.55f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}},text:"{lbl_json}"}}'
            )

            adv_key = f"mtgate:touch/{slug}_{pnl.panel_id}"
            adv_obj = {
                "criteria": {
                    "touch": {
                        "trigger": "minecraft:player_interacted_with_entity",
                        "conditions": {"entity": {"type": "minecraft:interaction", "nbt": f'{{Tags:["{ptag}"]}}'}},
                    }
                },
                "rewards": {"function": f"mtgate:panel/{slug}_{pnl.panel_id}"},
            }
            _write_lf(
                os.path.join(dp_sw, "mtgate", "advancement", "touch", f"{slug}_{pnl.panel_id}.json"),
                json.dumps(adv_obj, separators=(",", ":")),
            )
            _write_lf(
                os.path.join(dp_sw, "mtgate", "function", "panel", f"{slug}_{pnl.panel_id}.mcfunction"),
                "\n".join([
                    f"execute unless score #active mt.maps matches {mid} run return run advancement revoke @s only {adv_key}",
                    f"advancement revoke @s only {adv_key}",
                    "execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0",
                    "execute if score #phase mtg.match matches 1 unless entity @s[type=minecraft:player,tag=mtg.play] run return 0",
                    "execute if score #phase mtg.match matches 1 unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0",
                    "execute if score #phase mtg.match matches 1 unless score @s mtg.round = #round mtg.match run return 0",
                    "execute if score @s mtn.recall matches 1.. run return 0",
                    "execute at @s unless dimension minecraft:overworld run return 0",
                    f"execute unless entity @s[type=minecraft:player,gamemode=!spectator,{ARENA_SEL_FULL}] run return 0",
                    f"execute positioned {lx + 0.5} {ly + 0.5} {lz + 0.5} unless entity @s[distance=..5.5] run return 0",
                    f"execute unless block {lx} {ly} {lz} minecraft:lodestone run return 0",
                    f"execute if score @s mtg.work matches 1.. run function mtgate:work/cancel",
                    f'execute if items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{{mtgate:"switchyard_pull"}}] at @s run return run function mtgate:maps/{slug}/ctrl/{gid}/use_lever',
                    f"scoreboard players set @s mtg.panel {panel_seq_num}",
                    f"scoreboard players operation @s mtg.rev = {svar} mtg.rev",
                    "scoreboard players operation @s mtg.beat = #clock mtg.sys",
                    "scoreboard players set @s mtg.work 50",
                    "execute if entity @s[tag=mtg.asym] run scoreboard players set @s mtg.work 25",
                    "function mtgate:work/progress",
                ]),
            )
            _write_lf(
                os.path.join(mtgate_dst, "work", f"p_{panel_seq_num}.mcfunction"),
                "\n".join([
                    "execute unless dimension minecraft:overworld run return 0",
                    f"execute positioned {lx + 0.5} {ly + 0.5} {lz + 0.5} unless entity @s[distance=..5.5] run return run function mtgate:work/cancel",
                    f"execute unless block {lx} {ly} {lz} minecraft:lodestone run return run function mtgate:work/cancel",
                    f"execute unless score @s mtg.rev = {svar} mtg.rev run return run function mtgate:work/cancel",
                    "scoreboard players remove @s mtg.work 1",
                    "execute if score @s mtg.work matches 1.. run function mtgate:work/progress",
                    "execute if score @s mtg.work matches 0 run function mtgate:work/release_hud",
                    f"execute if score @s mtg.work matches 0 run function mtgate:maps/{slug}/ctrl/{gid}/use",
                ]),
            )
            work_tick_lines.append(f"execute if score @s mtg.panel matches {panel_seq_num} run return run function mtgate:maps/{slug}/work/p_{panel_seq_num}")

    if spec.midground_hook and spec.midground_hook.extra_wind_targets:
        for (lx, ly, lz), action_fn, pslug in spec.midground_hook.extra_wind_targets:
            ptag = f"mtgate.panel.{slug}_{pslug}"
            ltag = f"mtgate.label.{slug}_{pslug}"
            lbl_json = _escape_nbt_double_quoted_json(
                json.dumps({"text": "[泄压阀] 右键/风弹提前激发", "color": "gold", "bold": True}, ensure_ascii=False)
            )
            service_lines.append(
                f'execute if loaded {lx} {ly} {lz} positioned {lx + 0.5} {ly - 0.04:.2f} {lz + 0.5} unless entity @e[type=minecraft:interaction,tag={ptag},distance=..0.2] run summon minecraft:interaction ~ ~ ~ {{Tags:["mtgate.panel","{ptag}"],width:1.08f,height:1.08f,response:1b}}'
            )
            service_lines.append(
                f'execute if loaded {lx} {ly} {lz} positioned {lx + 0.5} {ly + 1.48:.2f} {lz + 0.5} unless entity @e[type=minecraft:text_display,tag={ltag},distance=..0.3] run summon minecraft:text_display ~ ~ ~ {{Tags:["mtgate.shaft_label","mtgate.dual_label","{ltag}"],billboard:"center",alignment:"center",see_through:1b,background:1073741824,brightness:{{block:15,sky:15}},transformation:{{scale:[0.58f,0.58f,0.58f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}},text:"{lbl_json}"}}'
            )
            adv_key = f"mtgate:touch/{slug}_{pslug}"
            adv_obj = {
                "criteria": {
                    "touch": {
                        "trigger": "minecraft:player_interacted_with_entity",
                        "conditions": {"entity": {"type": "minecraft:interaction", "nbt": f'{{Tags:["{ptag}"]}}'}},
                    }
                },
                "rewards": {"function": f"mtgate:panel/{slug}_{pslug}"},
            }
            _write_lf(
                os.path.join(dp_sw, "mtgate", "advancement", "touch", f"{slug}_{pslug}.json"),
                json.dumps(adv_obj, separators=(",", ":")),
            )
            _write_lf(
                os.path.join(dp_sw, "mtgate", "function", "panel", f"{slug}_{pslug}.mcfunction"),
                "\n".join([
                    f"execute unless score #active mt.maps matches {mid} run return run advancement revoke @s only {adv_key}",
                    f"advancement revoke @s only {adv_key}",
                    "execute unless score #phase mtg.match matches 1 run return 0",
                    "execute unless entity @s[type=minecraft:player,tag=mtg.play,gamemode=!spectator] run return 0",
                    f"execute positioned {lx + 0.5} {ly + 0.5} {lz + 0.5} unless entity @s[distance=..5.5] run return 0",
                    f"execute unless block {lx} {ly} {lz} minecraft:lodestone run return 0",
                    f"return run function {action_fn}",
                ]),
            )

    if len(status_tellraw_parts) > 1:
        status_lines.append(f"tellraw @s {json.dumps(status_tellraw_parts, ensure_ascii=False)}")
    service_lines.append(f"execute if entity @a[{ARENA_SEL_FULL},gamemode=!spectator] run function mtgate:players")

    _write_lf(os.path.join(mtgate_dst, "initial.mcfunction"), "\n".join(init_lines))
    _write_lf(os.path.join(mtgate_dst, "mask.mcfunction"), "\n".join(mask_lines))
    _write_lf(
        os.path.join(mtgate_dst, "load.mcfunction"),
        "\n".join([
            "scoreboard objectives add mt.gate dummy",
            "scoreboard objectives add mt.tool trigger",
            "scoreboard objectives add mt.status trigger",
            "scoreboard objectives add mtg.cool dummy",
            "scoreboard objectives add mtg.issue dummy",
            "scoreboard objectives add mtg.sys dummy",
            "scoreboard objectives add mtg.work dummy",
            "scoreboard objectives add mtg.panel dummy",
            "scoreboard objectives add mtg.rev dummy",
            "scoreboard objectives add mtg.beat dummy",
            "scoreboard objectives add mtg.last dummy",
            f"execute in minecraft:overworld run function mtgate:maps/{slug}/initial",
            f"function mtgate:maps/{slug}/mask",
            "execute as @a[scores={mtg.work=1..}] run function mtgate:work/cancel",
            "scoreboard players add #clock mtg.sys 2",
            "scoreboard players set #pulse mtg.sys 19",
        ]),
    )
    _write_lf(os.path.join(mtgate_dst, "service.mcfunction"), "\n".join(service_lines))
    _write_lf(os.path.join(mtgate_dst, "work", "tick.mcfunction"), "\n".join(work_tick_lines))
    _write_lf(os.path.join(mtgate_dst, "status", "show.mcfunction"), "\n".join(status_lines))
    _write_lf(os.path.join(mtgate_dst, "status", "n.mcfunction"), "return 0")
    _write_lf(os.path.join(mtgate_dst, "status", "e.mcfunction"), "return 0")
    _write_lf(
        os.path.join(mtgate_dst, "match", "reset_world.mcfunction"),
        "\n".join([
            "execute unless dimension minecraft:overworld run return 0",
            "function mttide:world/reset",
            "execute as @a[scores={mtg.work=1..}] run function mtgate:work/cancel",
            "scoreboard players reset * mtg.work",
            "scoreboard players reset * mtg.panel",
            "scoreboard players reset * mtg.rev",
            "scoreboard players reset * mtg.beat",
            "scoreboard players reset * mtg.last",
            "scoreboard players reset * mtg.cool",
            "scoreboard players reset * mtg.issue",
            "scoreboard players reset * mt.tool",
            "scoreboard players reset * mt.status",
            "scoreboard players set #repeat mtg.sys 0",
            "scoreboard players set #clock mtg.sys 0",
            "scoreboard players set #site mtg.sys 1",
            "scoreboard players set #pulse mtg.sys 19",
            f"function mtgate:maps/{slug}/initial",
            "function mtgate:service",
        ]),
    )

    # =========================================================================
    # E. `mtroller:maps/<slug>/**` (Map-Specific Midground Dynamic Mechanism Hook!)
    # =========================================================================
    mtroller_shaft = os.path.join(dp_sw, "mtroller", "function", "maps", "shaft")
    mtroller_dst = os.path.join(dp_sw, "mtroller", "function", "maps", slug)
    if os.path.exists(mtroller_dst):
        shutil.rmtree(mtroller_dst)
    _copy_classic_template_tree(mtroller_shaft, mtroller_dst)
    if spec.midground_hook:
        _write_lf(os.path.join(mtroller_dst, "load.mcfunction"), "\n".join(spec.midground_hook.load_cmds or ["return 0"]))
        _write_lf(os.path.join(mtroller_dst, "match", "reset.mcfunction"), "\n".join(spec.midground_hook.reset_cmds or ["return 0"]))
        _write_lf(os.path.join(mtroller_dst, "tick.mcfunction"), "\n".join(spec.midground_hook.tick_cmds or ["return 0"]))

    # =========================================================================
    # F. `mttide:maps/<slug>/**` (Flow-Field Monster Tide + WavePhysics NMS Integration)
    # =========================================================================
    mttide_classic = os.path.join(dp_sw, "mttide", "function", "maps", "classic")
    mttide_dst = os.path.join(dp_sw, "mttide", "function", "maps", slug)
    if os.path.exists(mttide_dst):
        shutil.rmtree(mttide_dst)
    _copy_classic_template_tree(mttide_classic, mttide_dst, skip_prefixes=("field/load.mcfunction",))

    _write_lf(os.path.join(mttide_dst, "field", "load.mcfunction"), "\n".join(ff.field_load_lines))
    _write_lf(
        os.path.join(mttide_dst, "field", "frame.mcfunction"),
        "\n".join([
            "scoreboard players add #epoch mt.field 1",
            "scoreboard players set #last_player mt.field -1",
            "scoreboard players operation #mask mt.field = #open_mask mt.gate",
        ]),
    )
    p0_ex = spec.tide.portal_0.exit_pos
    p1_ex = spec.tide.portal_1.exit_pos
    _write_lf(
        os.path.join(mttide_dst, "field", "portal_0.mcfunction"),
        "\n".join([
            f"scoreboard players set #dest mt.field {ff.portal_0_exit_room}",
            f"scoreboard players set #gx mt.field {p0_ex[0]}",
            f"scoreboard players set #gy mt.field {p0_ex[1]}",
            f"scoreboard players set #gz mt.field {p0_ex[2]}",
            f"data modify storage mttide:field_work goalpos set value [{p0_ex[0] + 0.5}d,{p0_ex[1]}d,{p0_ex[2] + 0.5}d]",
            f"execute positioned {p0_ex[0] + 0.5} {p0_ex[1]} {p0_ex[2] + 0.5} if entity @s[distance=..0.85] run scoreboard players set #near mt.field 1",
        ]),
    )
    _write_lf(
        os.path.join(mttide_dst, "field", "portal_1.mcfunction"),
        "\n".join([
            f"scoreboard players set #dest mt.field {ff.portal_1_exit_room}",
            f"scoreboard players set #gx mt.field {p1_ex[0]}",
            f"scoreboard players set #gy mt.field {p1_ex[1]}",
            f"scoreboard players set #gz mt.field {p1_ex[2]}",
            f"data modify storage mttide:field_work goalpos set value [{p1_ex[0] + 0.5}d,{p1_ex[1]}d,{p1_ex[2] + 0.5}d]",
            f"execute positioned {p1_ex[0] + 0.5} {p1_ex[1]} {p1_ex[2] + 0.5} if entity @s[distance=..0.85] run scoreboard players set #near mt.field 1",
        ]),
    )

    base_aabbs = [[sb.x1, sb.y1, sb.z1, sb.x2, sb.y2, sb.z2] for sb in (nb.safe_boxes + eb.safe_boxes)]
    _write_lf(
        os.path.join(mttide_dst, "range", "load.mcfunction"),
        "\n".join([
            "scoreboard objectives add mt.range dummy",
            "scoreboard objectives add mt.pickpid dummy",
            f"data modify storage mttide:range bases set value {json.dumps(base_aabbs, separators=(',', ':'))}",
        ]),
    )
    _write_lf(
        os.path.join(mttide_dst, "load.mcfunction"),
        "\n".join([
            "function mttide:field/load",
            "scoreboard objectives add mt.node dummy",
            "scoreboard objectives add mt.guard dummy",
            "scoreboard objectives add mt.glide dummy",
            "scoreboard objectives add mt.wave dummy",
            "scoreboard objectives add mt.vec dummy",
            "scoreboard objectives add mt.hold dummy",
            "scoreboard objectives add mt.id dummy",
            "scoreboard objectives add mt.from dummy",
            "scoreboard objectives add mt.phase dummy",
            "scoreboard objectives add mt.leg dummy",
            "scoreboard objectives add mt.i dummy",
            "scoreboard objectives add mt.dir dummy",
            "scoreboard objectives add mt.len dummy",
            "scoreboard objectives add mt.clear dummy",
            "scoreboard objectives add mt.level dummy",
            "scoreboard objectives add mt.recv dummy",
            "scoreboard objectives add mt.x dummy",
            "scoreboard objectives add mt.y dummy",
            "scoreboard objectives add mt.z dummy",
            "scoreboard objectives add mt.stall dummy",
            "scoreboard objectives add mt.hit dummy",
            "scoreboard objectives add mt.tier dummy",
            "team add mt_wave_path",
            "team modify mt_wave_path collisionRule never",
            "team modify mt_wave_path nametagVisibility never",
            "scoreboard players set #native_body mt.vec 0",
            "scoreboard players set #native_frame mt.vec 0",
            "scoreboard players set #retry_frame mt.vec 0",
            'bossbar add mttide:cycle {"translate":"minetide.text.62b1f6775929","fallback":"怪潮"}',
            "function mttide:hud/hide",
            "scoreboard players set #second mt.vec 20",
            "execute unless score #period mt.wave matches 1.. run scoreboard players set #period mt.wave 1800",
            "function mttide:pursuit/load",
            "execute unless score #init mt.wave matches 1 run function mttide:world/init",
            "scoreboard players set #speed mt.vec 185",
            "scoreboard players set #neg mt.vec -1",
            "scoreboard players set #two mt.vec 2",
            "scoreboard players set #three mt.vec 3",
            "scoreboard players set #minute mt.vec 1200",
            "scoreboard players set #tier mt.wave 0",
            "execute if score #active mt.wave matches 1 in minecraft:overworld positioned 0 64 0 run function mttide:world/resume",
        ]),
    )

    p0_sp = spec.tide.portal_0.spawn_pos
    p1_sp = spec.tide.portal_1.spawn_pos
    _write_lf(
        os.path.join(mttide_dst, "world", "start.mcfunction"),
        "\n".join([
            "execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0",
            "scoreboard players set #active mt.wave 1",
            "scoreboard players add #round mt.wave 1",
            "function mttide:squad/reset",
            "execute if score #phase mtg.match matches 1 run function mttide:world/strength",
            "scoreboard players set #age mt.wave 0",
            "scoreboard players set #empty mt.wave 0",
            "scoreboard players set #arrived mt.wave 0",
            "scoreboard players set #sent mt.wave 0",
            "scoreboard players set #stranded mt.wave 0",
            "scoreboard players set #hits mt.wave 0",
            "scoreboard players set #tries mt.wave 0",
            "scoreboard players set #alive mt.wave 0",
            "scoreboard players set #resume mt.wave 0",
            "scoreboard players set #wait mt.wave 0",
            "function mttide:world/quota",
            "function mttide:world/split_quota",
            "scoreboard players set #west mt.wave 0",
            "scoreboard players set #east mt.wave 0",
            "scoreboard players operation #first mt.wave = #round mt.wave",
            "scoreboard players operation #first mt.wave %= #two mt.vec",
            "scoreboard players operation #west_max mt.wave = #half mt.wave",
            "scoreboard players operation #east_max mt.wave = #total mt.wave",
            "scoreboard players operation #east_max mt.wave -= #half mt.wave",
            "execute if score #first mt.wave matches 0 run scoreboard players operation #west_max mt.wave >< #east_max mt.wave",
            "scoreboard players operation #pending mt.wave = #total mt.wave",
            "scoreboard players set #merged mt.wave 1",
            "scoreboard players set #cadence mt.wave 0",
            "scoreboard players set #batch mt.wave 1",
            f"scoreboard players set #delay mt.wave {spec.tide.spawn_interval_ticks}",
            "function mttide:world/claim",
            "scoreboard players set #hud_clock mt.wave 10",
            f"execute as @a[{ARENA_SEL_FULL},gamemode=!spectator] at @s run playsound minecraft:block.beacon.activate hostile @s ~ ~ ~ 0.65 0.8",
            "return 1",
        ]),
    )
    _write_lf(
        os.path.join(mttide_dst, "world", "active.mcfunction"),
        "\n".join([
            "execute if score #resume mt.wave matches 1.. run return run function mttide:world/warmup",
            "scoreboard players add #age mt.wave 1",
            f"execute unless entity @a[{ARENA_SEL_FULL},gamemode=!spectator] if score #demo mt.wave matches 0 run scoreboard players add #empty mt.wave 1",
            f"execute if entity @a[{ARENA_SEL_FULL},gamemode=!spectator] run scoreboard players set #empty mt.wave 0",
            "execute if score #empty mt.wave matches 200.. run scoreboard players set #pending mt.wave 0",
            "execute if score #age mt.wave matches 4200.. unless entity @e[type=#mttide:runners,tag=mt_tide,distance=0..] run return run function mttide:world/cancel",
            "execute if score #pending mt.wave matches 1.. run scoreboard players remove #delay mt.wave 1",
            "execute if score #pending mt.wave matches 1.. if score #delay mt.wave matches ..0 run function mttide:spawn/try",
            "function mttide:pursuit/players",
            "function mttide:physics/begin",
            "function mttide:squad/frame",
            "execute if score #native_frame mt.vec matches 1 run function mttide:physics/end",
            "execute store result score #alive mt.wave if entity @e[type=#mttide:runners,tag=mt_tide,distance=0..]",
            "execute if score #pending mt.wave matches 0 if score #alive mt.wave matches 0 run function mttide:world/finish",
        ]),
    )
    _write_lf(
        os.path.join(mttide_dst, "spawn", "merged.mcfunction"),
        "\n".join([
            f"scoreboard players set #delay mt.wave {spec.tide.spawn_interval_ticks}",
            f"execute if score #west mt.wave < #west_max mt.wave if loaded {p0_sp[0]} {p0_sp[1]} {p0_sp[2]} positioned {p0_sp[0] + 0.5} {p0_sp[1]} {p0_sp[2] + 0.5} run function mttide:spawn/dual_west",
            f"execute if score #east mt.wave < #east_max mt.wave if loaded {p1_sp[0]} {p1_sp[1]} {p1_sp[2]} positioned {p1_sp[0] + 0.5} {p1_sp[1]} {p1_sp[2] + 0.5} run function mttide:spawn/dual_east",
        ]),
    )
    _write_lf(
        os.path.join(mttide_dst, "spawn", "merged_n.mcfunction"),
        "\n".join([
            "function mttide:spawn/setup",
            "scoreboard players operation @s mt.squad = #vsquad mt.wave",
            "scoreboard players set @s mt.mode 4",
            "team join mt_wave_path @s",
            "scoreboard players add #west mt.wave 1",
        ]),
    )
    _write_lf(
        os.path.join(mttide_dst, "spawn", "merged_e.mcfunction"),
        "\n".join([
            "function mttide:spawn/setup",
            "scoreboard players operation @s mt.squad = #vsquad mt.wave",
            "scoreboard players set @s mt.mode 4",
            "team join mt_wave_path @s",
            "scoreboard players add #east mt.wave 1",
        ]),
    )

    # =========================================================================
    # G. Update Block Tags (`#mttide:field/ground`, `#mttide:field/clear`, `#mttide:sight`)
    # =========================================================================
    _merge_block_tag(os.path.join(dp_sw, "mttide", "tags", "block", "field", "ground.json"), ff.ground_blocks)
    _merge_block_tag(os.path.join(dp_sw, "mttide", "tags", "block", "field", "clear.json"), ff.clear_blocks)
    _merge_block_tag(os.path.join(dp_sw, "mttide", "tags", "block", "sight.json"), ff.clear_blocks)

    # =========================================================================
    # H. Update Map Registry, Lobby Paginated Wall, All Routers, & 8 JSON Predicates
    # =========================================================================
    reg_path = os.path.join(server_root, "dev_tools", "map_registry.json")
    registry = _load_or_init_registry(reg_path)
    entry = {
        "map_id": mid,
        "slug": slug,
        "display_name": spec.display_name,
        "subtitle": spec.subtitle,
        "i18n_key": spec.i18n_key,
        "part_count": part_count,
        "builtin": False,
        "ore_positions": [[o.pos[0] + 0.5, o.pos[1] + 0.5, o.pos[2] + 0.5] for o in spec.ore_nodes],
        "north_safe_boxes": [[sb.x1, sb.y1, sb.z1, sb.x2, sb.y2, sb.z2] for sb in nb.safe_boxes],
        "east_safe_boxes": [[sb.x1, sb.y1, sb.z1, sb.x2, sb.y2, sb.z2] for sb in eb.safe_boxes],
        "north_bank_pad": [nb.bank_pad.x1, nb.bank_pad.y1, nb.bank_pad.z1, nb.bank_pad.x2, nb.bank_pad.y2, nb.bank_pad.z2],
        "east_bank_pad": [eb.bank_pad.x1, eb.bank_pad.y1, eb.bank_pad.z1, eb.bank_pad.x2, eb.bank_pad.y2, eb.bank_pad.z2],
    }
    registry["maps"] = [m for m in registry["maps"] if m["map_id"] != mid and m["slug"] != slug]
    registry["maps"].append(entry)
    registry["maps"].sort(key=lambda m: m["map_id"])
    _write_lf(reg_path, json.dumps(registry, ensure_ascii=False, indent=2))

    _sync_all_routers_and_predicates(dp_root, registry)

    return {
        "map_id": mid,
        "slug": slug,
        "display_name": spec.display_name,
        "part_count": part_count,
        "room_count": len(ff.rooms),
        "policy_pool_count": ff.pool_count,
        "interior_air_volume": val_report.interior_air_volume,
        "walkable_cells": val_report.walkable_cells,
        "north_fast_out": val_report.north_fast_out_steps,
        "north_slow_back": val_report.north_slow_back_steps,
        "east_fast_out": val_report.east_fast_out_steps,
        "east_slow_back": val_report.east_slow_back_steps,
        "max_headroom": val_report.max_headroom,
        "median_headroom": val_report.median_headroom,
        "min_ore_solid_faces": val_report.min_ore_solid_faces,
        "cover_adjacent_ratio": val_report.cover_adjacent_ratio,
    }


def _merge_block_tag(tag_path: str, new_blocks: set[str]) -> None:
    if not os.path.exists(tag_path):
        return
    with open(tag_path, "r", encoding="utf-8") as f:
        data = json.load(f)
    vals = set(data.get("values", []))
    for b in new_blocks:
        if b and not b.startswith("#"):
            vals.add(b)
    data["values"] = sorted(vals)
    _write_lf(tag_path, json.dumps(data, ensure_ascii=False, separators=(",", ":")))


def _sync_all_routers_and_predicates(dp_root: str, registry: dict[str, Any]) -> None:
    """
    Synchronizes Lobby Wall (`minetide_maps`), `mtengine`, all 140+ `#active mt.maps` router functions,
    and all 8 multi-map JSON predicates from `registry`.
    """
    maps = sorted(registry["maps"], key=lambda m: m["map_id"])
    custom_maps = [m for m in maps if m["map_id"] >= 3]
    max_id = max(m["map_id"] for m in maps)

    # 1. Lobby Paginated Grid Wall (`minetide_maps`)
    dp_maps = os.path.join(dp_root, "minetide_maps", "data", "mtmaps", "function")
    catalog_list = [
        {
            "route": m["slug"],
            "choice": m["map_id"],
            "label": m["i18n_key"],
            "fallback": m["display_name"],
        }
        for m in maps
    ]
    for m in custom_maps:
        _write_lf(
            os.path.join(dp_maps, "ui", f"{m['slug']}.mcfunction"),
            "\n".join([
                'execute unless score #phase mtg.match matches 0 run return run tellraw @s {"translate":"minetide.mapmenu.locked","fallback":"只能在大厅准备阶段切换地图","color":"yellow"}',
                "execute unless dimension minecraft:overworld run return 0",
                "execute unless entity @s[x=29,y=139,z=13,dx=22,dy=10,dz=22] run return 0",
                f"scoreboard players set #choice mt.maps {m['map_id']}",
                "function mtmaps:ui/paint",
                "playsound minecraft:ui.button.click player @s ~ ~ ~ 0.4 1",
            ]),
        )

    _write_lf(
        os.path.join(dp_maps, "ui", "load.mcfunction"),
        "\n".join([
            "scoreboard objectives add mt.maps dummy",
            "scoreboard objectives add mt.map trigger",
            f"execute unless score #choice mt.maps matches 1..{max_id} unless score #choice mt.maps matches 99 run scoreboard players set #choice mt.maps 1",
            f"execute unless score #active mt.maps matches 1..{max_id} run scoreboard players set #active mt.maps 1",
            "scoreboard players set #paint mt.maps 0",
            "scoreboard players set #pulse mt.maps 20",
            f"data modify storage mtmaps:wall catalog set value {json.dumps(catalog_list, ensure_ascii=False, separators=(',', ':'))}",
            "scoreboard players set #wallpage mt.maps 0",
            "scoreboard players set #four mt.maps 4",
        ]),
    )

    disp_lines = [f"execute if score @s mt.map matches {m['map_id']} run function mtmaps:ui/{m['slug']}" for m in maps]
    disp_lines.append("execute if score @s mt.map matches 99 run function mtmaps:ui/random")
    disp_lines.append("scoreboard players set @s mt.map 0")
    _write_lf(os.path.join(dp_maps, "ui", "dispatch.mcfunction"), "\n".join(disp_lines))

    sel_lines = [
        "scoreboard players operation #next mt.maps = #choice mt.maps",
        f"execute if score #choice mt.maps matches 99 store result score #next mt.maps run random value 1..{max_id}",
    ]
    for m in maps:
        sel_lines.append(
            f'execute if score #next mt.maps matches {m["map_id"]} run tellraw @a[tag=mtg.member] {{"translate":"minetide.mapmenu.round","fallback":"本局地图：%s","color":"gold","with":[{{"translate":"{m["i18n_key"]}","fallback":"{m["display_name"]}","color":"aqua"}}]}}'
        )
    _write_lf(os.path.join(dp_maps, "select_round.mcfunction"), "\n".join(sel_lines))

    # 2. `mtengine` (`build_next`, `dispatch`, `clear`, `commit`)
    mteng = os.path.join(dp_root, "minetide_npcs", "data", "mtengine", "function")
    bn_lines = [
        f"execute if score #build mt.maps matches {m['map_id']} if score #part mtg.match matches {m['part_count']}.. run return run function mtengine:commit"
        for m in maps
    ]
    bn_lines.extend([
        "execute store result storage mtgame:reset cursor.part int 1 run scoreboard players get #part mtg.match",
        "function mtengine:dispatch with storage mtgame:reset cursor",
        "scoreboard players add #part mtg.match 1",
        "execute if score #budget mtg.match matches 1.. if score #changed mtg.match matches ..4095 run function mtengine:build_next",
    ])
    _write_lf(os.path.join(mteng, "build_next.mcfunction"), "\n".join(bn_lines))

    edisp = [
        f"$execute if score #build mt.maps matches {m['map_id']} run return run function mtgame:maps/{m['slug']}/arena/part/$(part)"
        for m in maps if m["map_id"] >= 2
    ]
    edisp.append("$return run function mtgame:arena/part/$(part)")
    _write_lf(os.path.join(mteng, "dispatch.mcfunction"), "\n".join(edisp))

    # Update remove_<id> & restore_<id> hooks at bottom of mtengine:clear & mtengine:commit
    with open(os.path.join(mteng, "clear.mcfunction"), "r", encoding="utf-8") as f:
        clr_base = [l for l in f.read().splitlines() if not l.startswith("execute if score #active mt.maps matches ") or "mtguard:reset" in l]
    for m in maps:
        clr_base.append(f"execute if score #active mt.maps matches {m['map_id']} run function mtengine:remove_{m['map_id']}")
    _write_lf(os.path.join(mteng, "clear.mcfunction"), "\n".join(clr_base))

    with open(os.path.join(mteng, "commit.mcfunction"), "r", encoding="utf-8") as f:
        cmt_lines = [l for l in f.read().splitlines() if "mtengine:restore_" not in l]
    # Insert restore_<id> right before trailing item/orb kill & finish_cancel
    tail_idx = next((i for i, l in enumerate(cmt_lines) if l.startswith("kill @e[type=minecraft:item")), len(cmt_lines))
    restores = [f"execute if score #active mt.maps matches {m['map_id']} run function mtengine:restore_{m['map_id']}" for m in maps]
    cmt_lines = cmt_lines[:tail_idx] + restores + cmt_lines[tail_idx:]
    _write_lf(os.path.join(mteng, "commit.mcfunction"), "\n".join(cmt_lines))

    # 3. Auto-upgrade every `#active mt.maps matches 2 -> <ns>:maps/shaft/<subpath>` router function across all datapacks!
    for dp_name in ("minetide_npcs", "minetide_switchyard"):
        data_dir = os.path.join(dp_root, dp_name, "data")
        for root, _, files in os.walk(data_dir):
            for fn in files:
                if not fn.endswith(".mcfunction"):
                    continue
                fp = os.path.join(root, fn)
                rel = os.path.relpath(fp, data_dir).replace("\\", "/")
                if "/function/maps/" in rel:
                    continue
                with open(fp, "r", encoding="utf-8") as f:
                    lines = f.read().splitlines()
                # Find any shaft router line
                shaft_idx = -1
                shaft_line = ""
                for idx, l in enumerate(lines):
                    if "if score #active mt.maps matches 2 run return run function " in l and ":maps/shaft/" in l:
                        shaft_idx = idx
                        shaft_line = l
                        break
                if shaft_idx == -1:
                    continue
                # Strip any previously generated `matches 3..` router lines right after `matches 2`
                prefix_macro = "$" if shaft_line.startswith("$") else ""
                after_fn = shaft_line.split("run return run function ", 1)[1]
                ns_part, rest_part = after_fn.split(":maps/shaft/", 1)
                cleaned = [
                    l for l in lines
                    if not (
                        "if score #active mt.maps matches " in l
                        and " run return run function " in l
                        and f"{ns_part}:maps/" in l
                        and "matches 2 " not in l
                    )
                ]
                # Re-locate shaft_idx in cleaned
                s_idx = next(i for i, l in enumerate(cleaned) if "matches 2 " in l and ":maps/shaft/" in l)
                extra_routes = [
                    f"{prefix_macro}execute if score #active mt.maps matches {m['map_id']} run return run function {ns_part}:maps/{m['slug']}/{rest_part}"
                    for m in custom_maps
                ]
                new_lines = cleaned[: s_idx + 1] + extra_routes + cleaned[s_idx + 1 :]
                _write_lf(fp, "\n".join(new_lines))

    # 4. Update all 8 multi-map JSON predicates cleanly (keeping terms for Map 1 & Map 2 verbatim, replacing terms for map_id >= 3)
    _sync_predicates(dp_root, custom_maps)


def _score_cond(mid: int) -> dict[str, Any]:
    return {
        "condition": "minecraft:value_check",
        "value": {
            "type": "minecraft:score",
            "target": {"type": "minecraft:fixed", "name": "#active"},
            "score": "mt.maps",
        },
        "range": mid,
    }


def _box_loc_cond(box: list[int]) -> dict[str, Any]:
    x1, y1, z1, x2, y2, z2 = box
    return {
        "condition": "minecraft:location_check",
        "predicate": {
            "dimension": "minecraft:overworld",
            "position": {
                "x": {"min": x1, "max": x2 + 0.999999},
                "y": {"min": y1, "max": y2 + 0.999999},
                "z": {"min": z1, "max": z2 + 0.999999},
            },
        },
    }


def _keep_builtin_terms(pred_path: str) -> tuple[dict[str, Any], list[dict[str, Any]]]:
    with open(pred_path, "r", encoding="utf-8") as f:
        data = json.load(f)
    kept = []
    for t in data.get("terms", []):
        sub = t.get("terms", [])
        if sub and sub[0].get("range") in (1, 2):
            kept.append(t)
    return data, kept


def _sync_predicates(dp_root: str, custom_maps: list[dict[str, Any]]) -> None:
    # 1. mtgame:match_mining
    p_mine = os.path.join(dp_root, "minetide_npcs/data/mtgame/predicate/match_mining.json")
    data, terms = _keep_builtin_terms(p_mine)
    for m in custom_maps:
        locs = [
            {"condition": "minecraft:location_check", "predicate": {"dimension": "minecraft:overworld", "position": {"x": p[0], "y": p[1], "z": p[2]}}}
            for p in m["ore_positions"]
        ]
        terms.append({
            "condition": "minecraft:all_of",
            "terms": [
                _score_cond(m["map_id"]),
                {"condition": "minecraft:entity_properties", "entity": "this", "predicate": {"type": "minecraft:player", "nbt": '{Tags:["mtg.play","mtg.kitted"]}'}},
                {"condition": "minecraft:value_check", "value": {"type": "minecraft:score", "target": {"type": "minecraft:fixed", "name": "#phase"}, "score": "mtg.match"}, "range": 1},
                {"condition": "minecraft:any_of", "terms": locs},
            ],
        })
    data["terms"] = terms
    _write_lf(p_mine, json.dumps(data, ensure_ascii=False, separators=(",", ":")))

    # 2. mtgame:recovery/{north,east,enemy_north,enemy_east}
    for rel, key in (
        ("minetide_npcs/data/mtgame/predicate/recovery/north.json", "north_safe_boxes"),
        ("minetide_npcs/data/mtgame/predicate/recovery/enemy_north.json", "north_safe_boxes"),
        ("minetide_npcs/data/mtgame/predicate/recovery/east.json", "east_safe_boxes"),
        ("minetide_npcs/data/mtgame/predicate/recovery/enemy_east.json", "east_safe_boxes"),
    ):
        fp = os.path.join(dp_root, rel)
        data, terms = _keep_builtin_terms(fp)
        for m in custom_maps:
            bterms = [_box_loc_cond(bx) for bx in m[key]]
            loc_node = bterms[0] if len(bterms) == 1 else {"condition": "minecraft:any_of", "terms": bterms}
            terms.append({"condition": "minecraft:all_of", "terms": [_score_cond(m["map_id"]), loc_node]})
        data["terms"] = terms
        _write_lf(fp, json.dumps(data, ensure_ascii=False, separators=(",", ":")))

    # 3. mtnpc:bank/{north_pad,east_pad}
    for rel, key in (
        ("minetide_npcs/data/mtnpc/predicate/bank/north_pad.json", "north_bank_pad"),
        ("minetide_npcs/data/mtnpc/predicate/bank/east_pad.json", "east_bank_pad"),
    ):
        fp = os.path.join(dp_root, rel)
        data, terms = _keep_builtin_terms(fp)
        for m in custom_maps:
            terms.append({"condition": "minecraft:all_of", "terms": [_score_cond(m["map_id"]), _box_loc_cond(m[key])]})
        data["terms"] = terms
        _write_lf(fp, json.dumps(data, ensure_ascii=False, separators=(",", ":")))

    # 4. mttide:in_team_base
    fp = os.path.join(dp_root, "minetide_switchyard/data/mttide/predicate/in_team_base.json")
    data, terms = _keep_builtin_terms(fp)
    for m in custom_maps:
        bterms = [_box_loc_cond(bx) for bx in (m["north_safe_boxes"] + m["east_safe_boxes"])]
        terms.append({"condition": "minecraft:all_of", "terms": [_score_cond(m["map_id"]), {"condition": "minecraft:any_of", "terms": bterms}]})
    data["terms"] = terms
    _write_lf(fp, json.dumps(data, ensure_ascii=False, separators=(",", ":")))
