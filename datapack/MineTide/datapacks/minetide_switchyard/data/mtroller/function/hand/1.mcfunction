execute positioned 54.5 79.5 67.5 unless entity @s[distance=..5.5] run return run function mtroller:hand/cancel
execute at @s anchored eyes facing 54.5 79.5 67.5 anchored feet positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.0002] run return run function mtroller:hand/cancel
execute unless block 54 79 67 minecraft:lodestone run return run function mtroller:hand/cancel
scoreboard players remove @s mtr.hand 1
execute if score @s mtr.hand matches 1.. run function mtroller:hand/progress
execute if score @s mtr.hand matches 0 run function mtgate:work/release_hud
execute if score @s mtr.hand matches 0 run function mtroller:open
