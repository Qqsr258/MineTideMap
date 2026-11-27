execute unless dimension minecraft:overworld run return 0
tellraw @s {"translate":"minetide.text.9967f6865c0a","fallback":"背包已满。腾出一格后输入 /trigger mt.tool 补领拉杆。","color":"yellow","italic":false}
return 0
