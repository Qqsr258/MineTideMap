execute store result storage mtach:progress arg.n int 1 run scoreboard players add @s mtach.dshown 1
function mtach:progress/grant_damage with storage mtach:progress arg
execute if score @s mtach.dshown < #target mtach.prog run function mtach:progress/next_damage
