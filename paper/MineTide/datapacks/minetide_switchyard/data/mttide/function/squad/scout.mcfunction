scoreboard players operation #slot mt.squad = @s mt.squad
scoreboard players operation #slot mt.squad %= #scan_period mt.squad
execute if score #known mt.range matches 1 run return run function mttide:range/scout
execute if score #slot mt.squad = #scan_slot mt.squad as @e[type=husk,tag=mt_member,distance=0..] at @s if entity @a[tag=mt_ready,distance=..8] run function mttide:squad/select
