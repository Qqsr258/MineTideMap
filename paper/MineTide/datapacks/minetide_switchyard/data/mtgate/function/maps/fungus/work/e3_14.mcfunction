execute unless dimension minecraft:overworld run return 0
execute positioned 103.5 78.5 19.5 unless entity @s[distance=..5.5] run return run function mtgate:work/cancel
execute at @s anchored eyes facing 103.5 78.5 19.5 anchored feet positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.0002] run return run function mtgate:work/cancel
execute unless block 103 78 19 minecraft:lodestone run return run function mtgate:work/cancel
execute unless score @s mtg.rev = #fb2n2 mtg.rev run return run function mtgate:work/cancel
scoreboard players remove @s mtg.work 1
execute if score @s mtg.work matches 1.. run function mtgate:work/progress
execute if score @s mtg.work matches 0 run function mtgate:work/release_hud
execute if score @s mtg.work matches 0 run function mtgate:fungus/n2/use
