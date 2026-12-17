execute if entity @s[tag=mtedit.editor] run return run scoreboard players set @s mt.edit 2
execute if entity @s[tag=mtg.member] run return run function mtgame:lobby/menu
tag @s add mtg.member
tag @s add minetide_arrived
execute if entity @s[gamemode=creative] run tag @s add mtg.was_creative
scoreboard players set @s mt.goal -2147483648
scoreboard players set @s mt.limit -2147483648
scoreboard players set @s mt.growth -2147483648
scoreboard players set @s mt.wavegap -2147483648
scoreboard players set @s mt.asym -2147483648
function mtgame:lobby/return
function mtgame:lobby/menu
