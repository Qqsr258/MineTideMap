scoreboard players operation #scan_slot mt.squad = #epoch mt.field
data modify storage mttide:range cache set value {}
scoreboard players operation #scan_slot mt.squad %= #scan_period mt.squad
execute store success score #players_near_map mt.squad if entity @a[tag=mt_ready,limit=1]
execute as @e[type=#mttide:runners,tag=mt_tide,distance=0..] unless score @s mt.id = #round mt.wave at @s run function mttide:mob/retire
execute as @e[type=#mttide:runners,tag=mt_tide,distance=0..] unless score @s mt.squad matches 1.. run function mttide:squad/assign
execute as @e[type=#mttide:runners,tag=mt_tide,distance=0..] run function mttide:squad/visit
