execute unless dimension minecraft:overworld run return 0
execute if score #phase mtg.match matches 1 run return run tellraw @s {"translate":"minetide.text.940ab53190b7","fallback":"放潮台需要矿闸拉杆，可在商店购买。","color":"yellow","italic":false}
tellraw @s {"translate":"minetide.text.1788932e44c1","fallback":"主手持矿闸拉杆，瞄准磁石右键。补领请输入 /trigger mt.tool","color":"yellow","italic":false}
return 0
