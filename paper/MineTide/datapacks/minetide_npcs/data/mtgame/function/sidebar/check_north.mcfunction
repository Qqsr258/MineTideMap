execute store result score #hp mtg.side run data get entity @s Health -1
execute if entity @s[tag=mtg.down] run scoreboard players set #hp mtg.side 0
execute store result score #max mtg.side run attribute @s minecraft:max_health get
scoreboard players set #green mtg.side 0
execute if entity @s[tag=mtg.carrier] run scoreboard players set #green mtg.side 1
execute if score @s mtg.sb_north matches 0 if score @s mtg.side_hp = #hp mtg.side if score @s mtg.side_max = #max mtg.side if score @s mtg.side_green = #green mtg.side run return 0
scoreboard players operation @s mtg.side_hp = #hp mtg.side
scoreboard players operation @s mtg.side_max = #max mtg.side
scoreboard players operation @s mtg.side_green = #green mtg.side
execute store result storage mtgame:sidebar row.hp int -1 run scoreboard players get #hp mtg.side
execute store result storage mtgame:sidebar row.max int 1 run scoreboard players get #max mtg.side
execute store result storage mtgame:sidebar row.id int 1 run scoreboard players get @s mtn.id
data modify storage mtgame:sidebar row.color set value "white"
execute if score #green mtg.side matches 1 run data modify storage mtgame:sidebar row.color set value "green"
data modify storage mtgame:sidebar row.objective set value "mtg.sb_north"
function mtgame:sidebar/name with storage mtgame:sidebar row
function mtgame:sidebar/render with storage mtgame:sidebar row
