execute if score @s mtn.recall matches 1.. run return run function mtgate:work/cancel
execute unless function mtgate:work/eligible run return run function mtgate:work/cancel
execute unless score @s mtg.beat = #clock mtg.sys run return run function mtgate:work/cancel
scoreboard players add @s mtg.beat 1
execute if score @s mtg.panel matches 1 run return run function mtgate:work/w1_1
execute if score @s mtg.panel matches 2 run return run function mtgate:work/w1_2
execute if score @s mtg.panel matches 3 run return run function mtgate:work/w2_3
execute if score @s mtg.panel matches 4 run return run function mtgate:work/w2_4
execute if score @s mtg.panel matches 5 run return run function mtgate:work/w3_5
execute if score @s mtg.panel matches 6 run return run function mtgate:work/w3_6
execute if score @s mtg.panel matches 7 run return run function mtgate:work/w4_7
execute if score @s mtg.panel matches 8 run return run function mtgate:work/w4_8
execute if score @s mtg.panel matches 9 run return run function mtgate:work/e1_9
execute if score @s mtg.panel matches 10 run return run function mtgate:work/e1_10
execute if score @s mtg.panel matches 11 run return run function mtgate:work/e2_11
execute if score @s mtg.panel matches 12 run return run function mtgate:work/e2_12
execute if score @s mtg.panel matches 13 run return run function mtgate:work/e3_13
execute if score @s mtg.panel matches 14 run return run function mtgate:work/e3_14
execute if score @s mtg.panel matches 15 run return run function mtgate:work/e4_15
execute if score @s mtg.panel matches 16 run return run function mtgate:work/e4_16
