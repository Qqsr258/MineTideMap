# Paper 矿井分区

运行所需的成品在 paper 目录内。大厅使用主世界，矿井使用 mtarena 命名空间。每张图在自己的维度中保留原坐标。日常维护使用 /mtedit 与 /mtedit done，备份维度目录和 MineTide/minetide-templates。调整道路后需另行更新寻路表。

| 地图 ID | 维度 | 地形快照 |
| --- | --- | --- |
| 1 | mtarena:classic | classic.nbt |
| 2 | mtarena:shaft | frozen.nbt |
| 3 | mtarena:fungus | fungus.nbt |
| 4 | mtarena:reactor | reactor.nbt |
| 5 | mtarena:cryolab | cryolab.nbt |
| 6 | mtarena:collider | collider.nbt |

## 一次性迁移工具

三个 Python 脚本记录从旧共享场地迁移的过程。输入需要迁移前的完整世界，含未压缩成 NBT 的怪潮表函数和全部建图函数。使用 Python 3、numpy、nbtlib。只对离线副本操作。不要将当前版本再次作为迁移输入。

1. 将旧世界的 datapacks 和 minetide-templates 复制到空白输出目录 runtime。
2. 在本目录依次运行 python bake.py OLD_WORLD runtime、python route.py OLD_WORLD runtime、python finalize.py OLD_WORLD runtime。OLD_WORLD 为旧世界的绝对路径。
3. 将 runtime 内的两个目录、同级 regions 下的六个维度文件夹与新版插件配套使用。核对自己的编辑和玩法坐标。现成发行包已包含迁移结果。

## 运行时

ArenaDistricts 在主线程持有当前维度的区块票并记录可变方块。后台任务只读取寻路数据。mtengine:request 发起选图，mtengine:commit 初始化机关与矿物，hub:depart 传送两队。StationDescent 读取同一个倒计时控制平台和乘员。结算时先回写本局记录，再运行各地图的 arena/finish。非正常中断恢复由 mtengine:recover 发起，分批重建快照。
