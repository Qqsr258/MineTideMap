execute unless dimension minecraft:overworld run return 0
tag @s add mtgate.visited
tellraw @s {"translate":"minetide.text.5c8b2d87c2b0","fallback":"主路内外闸互锁。右键门旁磁石，留在附近并朝向磁石 2.5 秒即可切闸。主手持拉杆立即切换。查路 /trigger mt.status　补领 /trigger mt.tool","color":"aqua","italic":false}
function mtgate:tool/request
