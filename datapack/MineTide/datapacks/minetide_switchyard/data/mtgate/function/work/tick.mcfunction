execute if score @s mtn.recall matches 1.. run return run function mtgate:work/cancel
execute unless function mtgate:work/eligible run return run function mtgate:work/cancel
execute unless score @s mtg.beat = #clock mtg.sys run return run function mtgate:work/cancel
scoreboard players add @s mtg.beat 1
execute if score @s mtg.panel matches 1 run return run function mtgate:work/na_outer_0
execute if score @s mtg.panel matches 2 run return run function mtgate:work/na_outer_1
execute if score @s mtg.panel matches 3 run return run function mtgate:work/na_inner_0
execute if score @s mtg.panel matches 4 run return run function mtgate:work/na_inner_1
execute if score @s mtg.panel matches 5 run return run function mtgate:work/na_0
execute if score @s mtg.panel matches 6 run return run function mtgate:work/na_1
execute if score @s mtg.panel matches 7 run return run function mtgate:work/nb_0
execute if score @s mtg.panel matches 8 run return run function mtgate:work/nb_1
execute if score @s mtg.panel matches 9 run return run function mtgate:work/ea_outer_0
execute if score @s mtg.panel matches 10 run return run function mtgate:work/ea_outer_1
execute if score @s mtg.panel matches 11 run return run function mtgate:work/ea_inner_0
execute if score @s mtg.panel matches 12 run return run function mtgate:work/ea_inner_1
execute if score @s mtg.panel matches 13 run return run function mtgate:work/ea_0
execute if score @s mtg.panel matches 14 run return run function mtgate:work/ea_1
execute if score @s mtg.panel matches 15 run return run function mtgate:work/eb_0
execute if score @s mtg.panel matches 16 run return run function mtgate:work/eb_1
