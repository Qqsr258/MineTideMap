execute unless dimension minecraft:overworld run return 0
scoreboard players set @s mt.tool 0
execute if score #phase mtg.match = #phase mtg.match run return run tellraw @s {"translate":"minetide.text.4ecf307411e6","fallback":"矿闸拉杆可在商店购买。","color":"gold","italic":false}
execute store result score @s mtg.sys run clear @s minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"}] 0
execute if score @s mtg.sys matches 1.. run return run function mtgate:feedback/already
execute if score @s mtg.issue matches 1.. run return run function mtgate:feedback/recent
execute unless function mtgate:tool/space run return run function mtgate:feedback/full
execute store result score @s mtg.sys run loot give @s loot mtgate:pull
execute unless score @s mtg.sys matches 1.. run return run function mtgate:feedback/full
scoreboard players set @s mtg.issue 30
tellraw @s {"translate":"minetide.text.543c6abc36b5","fallback":"已领取矿闸拉杆。放入主手，瞄准磁石面板右键。","color":"gold","italic":false}
