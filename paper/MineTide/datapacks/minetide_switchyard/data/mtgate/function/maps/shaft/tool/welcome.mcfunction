execute unless dimension minecraft:overworld run return 0
tag @s add mtgate.visited
tellraw @s {"translate":"minetide.shaft.variant.text.5c8b2d87c2b0","fallback":"W2/E3 与 W3/E2 互锁，其余四闸独立。C 已废弃。朝向磁石操作 2.5 秒，持矿闸拉杆立即切换。","color":"aqua","italic":false}
function mtgate:tool/request
