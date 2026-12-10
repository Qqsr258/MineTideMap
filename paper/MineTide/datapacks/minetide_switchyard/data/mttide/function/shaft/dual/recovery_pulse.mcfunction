scoreboard players add #recovery mt.dmiss 5
execute if score #recovery mt.dmiss matches ..5 run return 0
scoreboard players remove #recovery mt.dmiss 6
execute as @e[tag=mt.dual_return,tag=mt_tide,tag=!mt.dual_chasing,tag=!mt.dual_air] at @s run function mttide:shaft/dual/flow
