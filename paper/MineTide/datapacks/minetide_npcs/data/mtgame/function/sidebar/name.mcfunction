$execute if data storage mtgame:sidebar names.p$(id) run return run data modify storage mtgame:sidebar row.name set from storage mtgame:sidebar names.p$(id)
summon minecraft:armor_stand ~ ~ ~ {Tags:["mtg.sidebar_head"],Marker:1b,Invisible:1b,NoGravity:1b,Silent:1b}
loot replace entity @e[type=minecraft:armor_stand,tag=mtg.sidebar_head,distance=..0.1,limit=1] armor.head loot mtgame:rank/player_head
data modify storage mtgame:sidebar row.name set from entity @e[type=minecraft:armor_stand,tag=mtg.sidebar_head,distance=..0.1,limit=1] ArmorItems[3].components."minecraft:profile".name
item replace entity @e[type=minecraft:armor_stand,tag=mtg.sidebar_head,distance=..0.1,limit=1] armor.head with air
kill @e[type=minecraft:armor_stand,tag=mtg.sidebar_head,distance=..0.1,limit=1]
$data modify storage mtgame:sidebar names.p$(id) set from storage mtgame:sidebar row.name
