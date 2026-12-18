# MineTide 多地图解耦底座与自动化编译流水线规范 (`MAP_PIPELINE_SPEC.md`)

> **版本**：Wave 1 交付基线（Paper 1.21.4 / Java 21）  
> **服务端根目录**：`E:\MC\HMCL\MineTide-Server`（`@hmcl/MineTide-Server`）  
> **原始基线备份**：`E:\MC\HMCL\MineTide-Server\backups\orig_v1.1.1\`

---

## 一、 波次路由状态表（每轮严格只推进 1 个 Wave）

| 波次 | 目标任务 | 判定锚点 | 当前状态 |
| :--- | :--- | :--- | :--- |
| **Wave 1** | `MineTideShop.jar` 与 4 数据包解耦 + Python 模块化地图编译/全封闭校验/流场烘焙框架 + 本规范文档 | `dev_tools/MAP_PIPELINE_SPEC.md` 存在且冒烟通过 | **DONE** |
| **Wave 2** | 原创开发 **Map 3：`reactor`（熔核深井）**，落盘编译并接入大厅翻页选图墙 + 开服冒烟测试 | `dev_tools/map_registry.json` 含 `map_id=3` (`reactor`) | **DONE** |
| **Wave 3** | 原创开发 **Map 4：`cryolab`（超导磁浮所）**，落盘编译并接入大厅翻页选图墙 + 开服冒烟测试 | `dev_tools/map_registry.json` 含 `map_id=4` (`cryolab`) | **DONE** |
| **Wave 4** | 原创开发 **Map 5：`collider`（量子对撞环）**，落盘编译并接入大厅翻页选图墙 + 开服冒烟测试 | `dev_tools/map_registry.json` 含 `map_id=5` (`collider`) | **DONE** |
| **Wave 5** | 全地图（Map 1~5）开服巡检、切图/怪潮/刷矿/铁匠铺/矿闸压力测试与细节精修 | `collab_board` 标记 `ALL_WAVES_DONE` | **DONE (`ALL_WAVES_DONE`)** |

---

## 二、 Wave 1 底层解耦改造清单（后续波次无需重复修改）

### 1. 插件解耦（`plugins/MineTideShop.jar`，源码位于 `dev_tools/plugin_src/`）
使用 `E:\MC\java\zulu22\bin\javac.exe --release 21 -encoding UTF-8` 重编替换以下核心类（其余 23 个类与商店价格表 `shop_catalog.json` 保持 100% 字节级原味兼容）：
- **`AnvilInteraction.java`**：彻底移除 `Y == 78` 与 4 组写死 `(X, Z)` 铁砧坐标限制。现在在主世界点击或破坏任意铁砧（`ANVIL` / `CHIPPED_ANVIL` / `DAMAGED_ANVIL`）时，动态扫描半径 `2.5` 格（水平距离平方 `<= 5.0`、`dy <= 1.25`）内携带 `station_north_smith` / `north_smith` 或 `station_east_smith` / `east_smith` 标签的铁匠村民，自动映射至 `mtnpc:forge/<left_|use_><north|east>`，100% 兼容 Map 1/2 及任意高度/朝向的新地图基地。
- **`WavePhysics.java`**：将怪潮 NMS 实体扫描包围盒 `ARENA` 从 `(-2..130, 60..116, -2..130)` 扩展至 `(-66..258, 30..128, -66..258)`（顶高严格 `< 128.0`，完全避开 `Y=138..155` 的悬浮选图大厅）。
- **`WaveSteps.java`**：解除 `lane()` 中 `0..128, 64..112` 的隐藏坐标拦截，同步扩展至 `X/Z: -64..256, Y: 32..128`（保持 `0 <= y < 128` 以满足 `field_columns` 的 `y % 128` 房间编码协议）。

### 2. 数据包多图路由与空间包络扩展（`dev_tools/decouple_datapacks.py`）
- **通用竞技场空间包络 (`UNIVERSAL_ENVELOPE`)**：
  - **水平范围**：`X: -32 .. 159`, `Z: -32 .. 159`（最大支持 **192 × 192** 巨型赛场，对应 `12 × 12 = 144` 个强制加载区块 `-32..144`，通过 `store success` 引用计数保护大厅 9 个常驻区块票据）。
  - **垂直范围**：`Y: 32 .. 126`（顶高严格 `<= 126`，在大厅安全盒 `Y=128..168` 下方留出净空缓冲带）。
- **随机地图哨兵迁移**：大厅选图墙 `mtmaps` 原先将“随机地图”硬编码为 `#choice mt.maps = 3`，现已迁移至 **`#choice mt.maps = 99`**，释放 `3, 4, 5, ...` 作为正式地图 ID；大厅选图墙本身具备 4 槽翻页网格 UI（`mtmaps:ui/grid/*`），当 `storage mtmaps:wall catalog` 条目 `> 4` 时自动激活 `◀ / ▶` 翻页按钮！
- **JSON 谓词反选修复**：将 `mtgame:match_mining`、`mtgame:recovery/*`、`mtnpc:bank/*`、`mttide:in_team_base` 共 8 个核心 JSON 谓词中 Map 1 分支的 `inverted(range: 2)` 修正为显式 `range: 1`，消除 `#active >= 3` 误命中 Map 1 坐标的隐患。

---

## 三、 Python 地图编译器底座 API（`dev_tools/map_compiler/`）

在 Wave 2 / 3 / 4 中编写 `dev_tools/build_map3_reactor.py`、`build_map4_cryolab.py`、`build_map5_collider.py` 时，直接调用 `map_compiler` 一键完成三维体素构建、物理全封闭验证、怪潮多矿闸状态流场烘焙及 4 数据包全路由挂载：

### 1. 模块职责
- `map_compiler.schema`：`ArenaBounds`、`MapSpec`、`BaseStationSpec`、`OreNodeSpec`、`GateSpec`、`GatePanelSpec`、`TideSpec`、`MidgroundHookSpec`。
- `map_compiler.voxel`：
  - `VoxelGrid(bounds)`：支持 `set`、`fill`、`fill_box`、`fill_hollow`、`fill_cylinder`（环形/圆柱体素建模）以及 **3D Greedy Box Mesher**（自动分解为 `<=32,768` 体积的最优 `fill`/`setblock` 序列并按 `20 TPS` 渐进刷图预算切分为 `arena/part/0..P-1.mcfunction`，同时自动清理旧图外围残留体素）。
  - `Prefabs`（拒绝火柴盒参数化预制件库）：
    - `Prefabs.ribbed_corridor(...)`：带凹凸墙体肋拱、阵营/工业色带、顶棚管线照明与**双层透光格栅地板**（底层蛙明灯/海晶灯导槽 + 表层铜格栅/玻璃）的封闭工业廊道；
    - `Prefabs.catwalk_bridge(...)`：带护栏、下视风弹狙击视野与战术跳劈缺口的上层天桥；
    - `Prefabs.build_faction_base(...)`：自动构建青队（`north`）/橙队（`east`）高科基地舱室（含 `7×4` 黑混凝土战术大屏墙、`3×3` 发光交矿垫、铁匠+铁砧工位、补给商人工位、陈列台与色带肋柱），直接返回精确对齐的 `BaseStationSpec`；
    - `Prefabs.install_gate_portal(...)`：布置矿闸物理屏障、`minecraft:lodestone` 磁石控制面板与 `waxed_copper_bulb` 状态指示灯，直接返回 `GateSpec`。
- `map_compiler.validator.validate_map(grid, spec)`（硬性质量门禁，不通过直接抛异常阻断落盘）：
  1. **反蘑菇洞穴红线**：扫描全部已用方块，一旦出现菌丝、蘑菇块、菌光体等禁用方块立即报错；
  2. **100% 物理全封闭 3D 洪泛校验**：从双方出生点、铁匠/商人、全部矿点、怪潮出入口发起三维 6 邻域 BFS（将所有动态矿闸视为开启态、所有非实体方块/门/活板门视为可穿透），一旦触及 `ArenaBounds` 任一外表面立即报出精确泄漏坐标链，确保**风弹连跳与坠落零越界可能**；
  3. **“快去慢回”非对称拓扑校验**：自动构建含单向高台速降（`drop <= 10`）与常规攀爬（`jump <= 1`）的玩家寻路图，验证全矿点可达性并量化打印 `fast_out_steps < slow_back_steps`。
- `map_compiler.flowfield.bake_flowfield(grid, spec)`：
  - 自动提取可行走表面并合并更新 `#mttide:field/ground`、`#mttide:field/clear`、`#mttide:sight` 方块标签；
  - 执行 2D 贪心矩形平房分解（`1000000 + room * 128 + y`，原生激活 `WaveSteps` NMS 直线追击）与 Format-B 宽门洞投影出口提取；
  - 对全部 `2^G`（最多 6 扇动态矿闸 = 64 种开关组合）运行全源最短路 Dijkstra，压缩去重为 16 槽 `mttide:field_pool` 与 `field_policy`。
- `map_compiler.datagen.compile_and_install_map(grid, spec)`：
  - 自动生成 `mtgame:maps/<slug>/**`、`mtnpc:maps/<slug>/**`（含**从三维体素自动渲染的 `24×21` Unicode 基地战术平面图 + 实时怪潮雷达箭头校准** + 隐形悦灵风弹振动监听 `wind_ear`）、`mtgate:maps/<slug>/**`（支持徒手 2.5s 读条、矿闸拉杆秒切、上层天桥风弹远程切闸与关闸碾杀）、`mtroller:maps/<slug>/**`（挂载 `MidgroundHookSpec` 中场专属机制）、`mttide:maps/<slug>/**`；
  - 自动更新 `dev_tools/map_registry.json`、大厅翻页选图墙 `storage mtmaps:wall catalog`、`select_round` 随机池 `1..N`、`mtengine` 分片调度器、全部 140+ 路由函数与 8 个多图 JSON 谓词。

### 2. 标准编译调用模板
```python
from map_compiler import (
    AABB, ArenaBounds, MapSpec, MidgroundHookSpec,
    OreNodeSpec, PortalSpec, Prefabs, TideSpec, VoxelGrid,
    compile_and_install_map,
)

def build_and_deploy():
    bounds = ArenaBounds(-12, 54, -12, 139, 109, 139)
    grid = VoxelGrid(bounds)
    # 1. 构建外骨骼封闭穹顶、双层腔体、单向速降/滑道、截杀咽喉矿闸与上层天桥...
    # 2. 组装 MapSpec (map_id=3/4/5, gates, ore_nodes, tide, midground_hook)
    result = compile_and_install_map(grid, spec)
    print("Compiled & installed:", result)
```

---

## 四、 Map 3 / Map 4 / Map 5 强制差异化设计排期（严禁换皮复用）

每轮开发新图前必须核对下表，确保三张地图在**空间拓扑、视觉色盘、单向投送方式、咽喉截杀结构、中场动态机制**五个维度完全正交：

### 1. 【Wave 2 排期】Map 3：`reactor` ——「熔核深井」(高能聚变反应堆 / 重工熔铸深井)
- **地图编号与路由**：`map_id = 3`, `slug = "reactor"`, `display_name = "熔核深井"`
- **建议包络**：`X: -12..139, Y: 54..109, Z: -12..139`（`152 × 56 × 152`）
- **视觉色盘与建筑语汇**：
  - 主材：`polished_tuff`、`tuff_bricks`、`chiseled_tuff_bricks`、`deepslate_bricks`；
  - 金属与透光层：`waxed_copper_grate`、`waxed_oxidized_cut_copper`、`waxed_weathered_cut_copper`、双层铜格栅下铺 `ochre_froglight`（暖橙）与熔渣导流槽（密封玻璃罩下的 `magma_block` / `lava` 视觉热源，严禁裸露致死岩浆破坏原味经济）、重型铁链吊索与避雷针汇流排。
- **空间拓扑（双层高低差同心深井 + 对角高台基地）**：
  - 青队（NW 高台 `Y=84`）与橙队（SE 高台 `Y=84`）呈对角布置；
  - **快去单向投送**：基地正门设**气动泄压速降井（Pneumatic Drop-Airlock）**，出门加速直接垂直坠入 `Y=68` 反应堆底层富矿环廊（单向 `16` 格落差，绝对无法逆向爬回！）；
  - **慢回截杀咽喉**：满载矿工撤退必须沿两侧 **S 型折返熔铸爬升坡道（`Y=68 -> 76 -> 84`）** 回城，途中必经 4 扇可互锁/切闸的**重型泄压防爆闸门（`G1..G4`）**；
  - **上层天桥闭环**：`Y=80` 悬挑环形检修天桥横跨深井上方，分布 16+ 副矿点，可直接俯瞰底层发光持钻矿工，并向下方防爆闸门旁的 `lodestone` 磁石面板投掷**风弹**远程关闸截杀或跳劈伏击！
- **中场专属机制（`MidgroundHookSpec`：反应堆周期性过载热浪）**：
  - 每 `900 tick`（45 秒）触发一次持续 `160 tick`（8 秒）的**堆芯过载泄压**（提前 5 秒通过铜灯频闪 + 警报音效 + 粒子预警）：过载期间底层内环散热格栅区喷发高温蒸汽（对停留在最内圈未撤离的生物施加短暂凋零/灼烧压迫与减速，迫使底层采矿玩家走位至冷却掩体或抢上中层天桥），同时过载结束瞬间额外催熟一轮中心富矿刷新！

### 2. 【Wave 3 排期】Map 4：`cryolab` ——「超导磁浮所」(低温超导 / 极地磁浮研究所)
- **地图编号与路由**：`map_id = 4`, `slug = "cryolab"`, `display_name = "超导磁浮所"`
- **建议包络**：`X: -24..151, Y: 62..109, Z: 4..123`（`176 × 48 × 120` 长轴多腔体拓扑）
- **视觉色盘与建筑语汇**：
  - 主材：`smooth_quartz`、`quartz_bricks`、`iron_block`、`deepslate_tiles`、`chiseled_deepslate`；
  - 低温超导视觉：`blue_ice`、`packed_ice`、`sea_lantern`、`pearlescent_froglight`、`cyan_stained_glass` / `light_blue_stained_glass` 冷凝导管阵列与实验舱穹顶拱肋。
- **空间拓扑（长轴三腔体镜像实验室 + 蓝冰磁浮高速滑轨）**：
  - 彻底区别于 Map 3 的深井结构，采用**东西超长轴三并列实验腔体**（北离心机舱、中央超导磁体主厅、南同位素冷库）；
  - **快去单向投送**：基地出口架设架空**单向蓝冰磁浮加速滑道（Maglev Launch Track）**，配合阶梯断口飞跃 `5` 格落差直达中场三大腔体侧翼（极速滑行中配合 `MineTideSpeedStick` 速度击退棒博弈感拉满）；
  - **慢回截杀咽喉**：撤退回基地必须经过横跨低温深渊的**双道电磁断桥咽喉（`G1..G4` 电磁栅栏闸门）**；
  - **上层天桥闭环**：`Y=84` 透光石英玻璃观察廊贯穿三腔体顶部，提供副矿采集、跨腔体快速转线与向下风弹远程切闸封路能力。
- **中场专属机制（`MidgroundHookSpec`：超导磁浮脉冲与液氮寒潮）**：
  - 周期性激活**超导推进脉冲**：处于蓝冰磁浮主轨上的玩家获得短暂 `Speed II` 极速机动，而中央超导磁体底部冷槽周期性弥漫**液氮寒雾**（雪花粒子 + 短暂冰冻迟缓压迫），强化滑轨走位、击退棒地形压制与电磁闸门封堵的联动博弈！

### 3. 【Wave 4 排期】Map 5：`collider` ——「量子对撞环」(量子钟表 / 环形粒子对撞机)
- **地图编号与路由**：`map_id = 5`, `slug = "collider"`, `display_name = "量子对撞环"`
- **建议包络**：`X: -20..147, Y: 60..109, Z: -20..147`（`168 × 50 × 168` 纯圆环/辐射几何拓扑）
- **视觉色盘与建筑语汇**：
  - 主材：`polished_blackstone_bricks`、`chiseled_polished_blackstone`、`gilded_blackstone`、`crying_obsidian`；
  - 精密光学与紫晶谐振：`amethyst_block`、`tinted_glass`、`waxed_copper_bulb` 阵列控光、`soul_lantern`、`end_rod` 粒子束准直器。
- **空间拓扑（同心三环同步加速器 + 四象限辐射束流通道）**：
  - 使用 `VoxelGrid.fill_cylinder` 构建真正的**多层同心圆环拓扑**（外环维护廊 `R≈62`、中环对撞束流环 `R≈38`、中心切伦科夫探测器核心穹顶 `R≈16`），通过 4 条象限辐射束流通道十字/X 型贯通，彻底告别直角走廊；
  - **快去单向投送**：两队基地位于外环切线注入舱，通过**相位弹射滑槽**单向跃入中环与中心探测器富矿核；
  - **慢回截杀咽喉**：从中心探测器撤回外环基地必须穿过象限辐射束流咽喉上的 **4 扇相位扇区闸门（`G1..G4`）**；
  - **上层天桥闭环**：`Y=83` 悬浮**钟表齿轮环廊（`R≈28`）**环绕中心探测器核心上空，兼具紫晶副矿点、360° 俯视全象限动向及向下投掷风弹切变扇区闸门的战略制高点。
- **中场专属机制（`MidgroundHookSpec`：相位轮转光弧与共鸣侦测脉冲）**：
  - 每 `600 tick`（30 秒）对撞环顺时针轮转一次**高能束流象限相位**（紫晶共鸣音效 + 对应象限 `waxed_copper_bulb` 光弧点亮）并在中心探测器核心激发一次**切伦科夫共鸣侦测脉冲**，使中心核心区内玩家短暂显形（`glowing` 3 秒），令上层齿轮环廊侦察与风弹远程锁闸形成高强度心理博弈！

---

## 五、 开服冒烟与安全关服SOP（每轮必做）

1. **前置进程清理**：动工修改 jar 或数据包前确认无残留 MineTide Java 进程。
2. **启动 Paper 1.21.4 冒烟测试**：
   - 使用 `proc_manage(action="start", cwd="E:\\MC\\HMCL\\MineTide-Server", command="& 'E:\\MC\\java\\azul_zulu_jre21.0.13+1\\bin\\java.exe' '-Dfile.encoding=UTF-8' -Xms1G -Xmx3G -jar paper-1.21.4-232.jar nogui", ready_pattern="Done \\(", wait_sec=25)` 启动服务端。
   - 验证日志零 `ERROR` / 零数据包函数解析失败（检查 `Loaded 4 data packs` 或执行 `datapack list enabled`、`plugins`、`function mtmaps:ui/load`、`function mtengine:build_next` 冒烟）。
3. **强制安全关服（铁律）**：
   - 测试通过后必须调用 `proc_manage(action="write", proc_id=..., input="stop\n", wait_pattern="Closing Server|ThreadedAnvilChunkStorage", wait_timeout_sec=15)` + `proc_manage(action="stop", proc_id=...)`，确认进程退出、释放全部 `session.lock` 与文件锁，绝不留后台僵尸进程给下一轮定时任务！
