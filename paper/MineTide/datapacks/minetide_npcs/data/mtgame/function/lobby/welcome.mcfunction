tag @s add mtg.seen
execute if entity @s[gamemode=creative] run function mtgame:lobby/invite
execute if entity @s[gamemode=spectator] run function mtgame:lobby/invite
