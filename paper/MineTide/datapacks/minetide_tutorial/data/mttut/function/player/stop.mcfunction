tag @s remove mttut.watching
scoreboard players reset @s mttut.s
scoreboard players reset @s mttut.sneak
spectate
stopsound @s
title @s clear
function mtgame:lobby/return
title @s actionbar {"text":"已退出新手教学","color":"aqua"}
