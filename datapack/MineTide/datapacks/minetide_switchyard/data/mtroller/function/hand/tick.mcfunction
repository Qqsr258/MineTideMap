execute if score @s mtn.recall matches 1.. run return run function mtroller:hand/cancel
execute unless function mtgate:work/eligible run return run function mtroller:hand/cancel
execute unless score @s mtr.beat = #clock mt.roll run return run function mtroller:hand/cancel
execute if score #left mt.roll matches 1.. run return run function mtroller:hand/cancel
scoreboard players add @s mtr.beat 1
execute if score @s mtr.side matches 0 run return run function mtroller:hand/0
execute if score @s mtr.side matches 1 run return run function mtroller:hand/1
