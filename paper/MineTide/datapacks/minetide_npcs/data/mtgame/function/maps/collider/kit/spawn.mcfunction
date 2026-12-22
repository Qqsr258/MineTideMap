function mtgame:kit/teleport
execute if entity @s[team=mt_north] in mtarena:collider run spawnpoint @s 63 76 12 0
execute if entity @s[team=mt_east] in mtarena:collider run spawnpoint @s 63 76 115 180
function mtnpc:perks/vitality
execute if entity @s[tag=mtg.asym] run function mtnpc:perks/asym_vitality
effect give @s minecraft:instant_health 1 8 true
