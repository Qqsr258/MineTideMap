execute unless dimension minecraft:overworld run return 0
execute positioned 95.5 75.5 106.5 unless entity @s[distance=..5.5] run return run function mtgate:work/cancel
execute unless block 95 75 106 minecraft:lodestone run return run function mtgate:work/cancel
execute unless score @s mtg.rev = #reactor_g2 mtg.rev run return run function mtgate:work/cancel
scoreboard players remove @s mtg.work 1
execute if score @s mtg.work matches 1.. run function mtgate:work/progress
execute if score @s mtg.work matches 0 run function mtgate:work/release_hud
execute if score @s mtg.work matches 0 run function mtgate:maps/reactor/ctrl/g2/use
