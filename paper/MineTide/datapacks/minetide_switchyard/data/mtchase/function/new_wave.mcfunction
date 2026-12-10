data modify storage mttide:smooth goals set value {}
scoreboard players set #next mt.wayid 0
function mtchase:reset
scoreboard players operation #live_round mt.chase = #round mt.wave
scoreboard players set #beat mt.chase 3
scoreboard players operation #tier_checked mt.chase = #tier mt.wave
execute as @e[type=#mttide:runners,tag=mt_tide] unless score @s mt.id = #round mt.wave at @s run function mttide:mob/retire
