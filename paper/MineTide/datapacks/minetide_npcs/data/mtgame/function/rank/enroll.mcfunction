$scoreboard players set @s mtg.rside $(side)
$data modify storage mtgame:rank_work entry set value {side:$(side),kills:0}
data modify storage mtgame:rank_work entry.uuid set from entity @s UUID
summon minecraft:armor_stand ~ ~ ~ {Tags:["mtg.rank_capture"],Marker:1b,Invisible:1b,NoGravity:1b,Silent:1b}
loot replace entity @e[type=minecraft:armor_stand,tag=mtg.rank_capture,distance=..0.1,limit=1] armor.head loot mtgame:rank/player_head
data modify storage mtgame:rank_work entry.name set from entity @e[type=minecraft:armor_stand,tag=mtg.rank_capture,distance=..0.1,limit=1] ArmorItems[3].components."minecraft:profile".name
item replace entity @e[type=minecraft:armor_stand,tag=mtg.rank_capture,distance=..0.1,limit=1] armor.head with air
kill @e[type=minecraft:armor_stand,tag=mtg.rank_capture,distance=..0.1,limit=1]
data modify storage mtgame:rank journal.roster append from storage mtgame:rank_work entry
function mtach:journal/enter
