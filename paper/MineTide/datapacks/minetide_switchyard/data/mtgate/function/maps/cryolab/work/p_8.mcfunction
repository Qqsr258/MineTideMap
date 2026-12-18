execute unless dimension minecraft:overworld run return 0
execute positioned 100.5 72.5 88.5 unless entity @s[distance=..5.5] run return run function mtgate:work/cancel
execute unless block 100 72 88 minecraft:lodestone run return run function mtgate:work/cancel
execute unless score @s mtg.rev = #cryolab_g2 mtg.rev run return run function mtgate:work/cancel
scoreboard players remove @s mtg.work 1
execute if score @s mtg.work matches 1.. run function mtgate:work/progress
execute if score @s mtg.work matches 0 run function mtgate:work/release_hud
execute if score @s mtg.work matches 0 run function mtgate:maps/cryolab/ctrl/g2/use
