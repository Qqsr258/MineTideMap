function mtgame:kit/teleport
execute if entity @s[team=mt_north] in mtarena:shaft run spawnpoint @s 41 78 115 180
execute if entity @s[team=mt_east] in mtarena:shaft run spawnpoint @s 87 78 115 180
function mtnpc:perks/vitality
execute if entity @s[tag=mtg.asym] run function mtnpc:perks/asym_vitality
effect give @s minecraft:instant_health 1 8 true
