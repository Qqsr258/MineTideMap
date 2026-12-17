execute if score @s mtn.recall matches 1.. run return run function mtgate:work/cancel
execute unless function mtgate:work/eligible run return run function mtgate:work/cancel
execute unless score @s mtg.beat = #clock mtg.sys run return run function mtgate:work/cancel
scoreboard players add @s mtg.beat 1
execute if score @s mtg.panel matches 1 run return run function mtgate:maps/reactor/work/p_1
execute if score @s mtg.panel matches 2 run return run function mtgate:maps/reactor/work/p_2
execute if score @s mtg.panel matches 3 run return run function mtgate:maps/reactor/work/p_3
execute if score @s mtg.panel matches 4 run return run function mtgate:maps/reactor/work/p_4
execute if score @s mtg.panel matches 5 run return run function mtgate:maps/reactor/work/p_5
execute if score @s mtg.panel matches 6 run return run function mtgate:maps/reactor/work/p_6
execute if score @s mtg.panel matches 7 run return run function mtgate:maps/reactor/work/p_7
execute if score @s mtg.panel matches 8 run return run function mtgate:maps/reactor/work/p_8
execute if score @s mtg.panel matches 9 run return run function mtgate:maps/reactor/work/p_9
execute if score @s mtg.panel matches 10 run return run function mtgate:maps/reactor/work/p_10
execute if score @s mtg.panel matches 11 run return run function mtgate:maps/reactor/work/p_11
execute if score @s mtg.panel matches 12 run return run function mtgate:maps/reactor/work/p_12
execute if score @s mtg.panel matches 13 run return run function mtgate:maps/reactor/work/p_13
execute if score @s mtg.panel matches 14 run return run function mtgate:maps/reactor/work/p_14
