function mtgame:kit/teleport
execute if entity @s[team=mt_north] in minecraft:overworld run spawnpoint @s 11 76 63 -90
execute if entity @s[team=mt_east] in minecraft:overworld run spawnpoint @s 116 76 63 90
function mtnpc:perks/vitality
execute if entity @s[tag=mtg.asym] run function mtnpc:perks/asym_vitality
effect give @s minecraft:instant_health 1 8 true
