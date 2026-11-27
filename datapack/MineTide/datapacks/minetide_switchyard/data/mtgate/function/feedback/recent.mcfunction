execute unless dimension minecraft:overworld run return 0
tellraw @s {"translate":"minetide.text.e1fa4988b087","fallback":"拉杆刚刚发放。补领间隔为 30 秒，请稍后重试。","color":"yellow","italic":false}
return 0
