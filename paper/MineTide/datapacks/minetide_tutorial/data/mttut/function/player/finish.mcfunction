tag @s remove mttut.watching
scoreboard players reset @s mttut.s
scoreboard players reset @s mttut.sneak
spectate
stopsound @s
function mtgame:lobby/return
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2
