execute if score #active mt.maps matches 3 run return run function mtgate:maps/fungus/work/e2_11
execute unless dimension minecraft:overworld run return 0
execute positioned 71.5 79.5 104.5 unless entity @s[distance=..5.5] run return run function mtgate:work/cancel
execute at @s anchored eyes facing 71.5 79.5 104.5 anchored feet positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.0002] run return run function mtgate:work/cancel
execute unless block 71 79 104 minecraft:lodestone run return run function mtgate:work/cancel
execute unless score @s mtg.rev = #pair2 mtg.rev run return run function mtgate:work/cancel
scoreboard players remove @s mtg.work 1
execute if score @s mtg.work matches 1.. run function mtgate:work/progress
execute if score @s mtg.work matches 0 run function mtgate:work/release_hud
execute if score @s mtg.work matches 0 run function mtgate:shaft/e2/use
