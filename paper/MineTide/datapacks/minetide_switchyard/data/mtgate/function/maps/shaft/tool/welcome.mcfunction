execute unless dimension minecraft:overworld run return 0
tag @s add mtgate.visited
tellraw @s {"translate":"minetide.shaft.variant.text.5c8b2d87c2b0","fallback":"W1/W4、E1/E4、W2/E2、W3/E3 各自互锁。对准磁石 2.5 秒操作，矿闸拉杆可立即切换。","color":"aqua","italic":false}
function mtgate:tool/request
