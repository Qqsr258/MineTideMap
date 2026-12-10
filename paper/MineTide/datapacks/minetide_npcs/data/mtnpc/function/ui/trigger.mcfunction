execute if score #gui mtn.sys matches 1.. run return run scoreboard players set @s mtn.buy 0
execute unless function mtnpc:ui/guard_shop run return run function mtnpc:ui/close_chat
execute if score @s mtn.buy matches 100 run scoreboard players set @s mtn.page 0
execute if score @s mtn.buy matches 101 run scoreboard players set @s mtn.page 1
execute if score @s mtn.page matches 1 if score @s mtn.buy matches 15 run function mtnpc:ui/act/stone_axe
execute if score @s mtn.page matches 1 if score @s mtn.buy matches 5 run function mtnpc:ui/act/stick
execute if score @s mtn.page matches 1 if score @s mtn.buy matches 6 run function mtnpc:ui/act/mace
execute if score @s mtn.page matches 1 if score @s mtn.buy matches 7 run function mtnpc:ui/act/crossbow
execute if score @s mtn.page matches 1 if score @s mtn.buy matches 2 run function mtnpc:ui/act/arrow
execute if score @s mtn.page matches 1 if score @s mtn.buy matches 18 run function mtnpc:ui/act/slow_arrow
execute if score @s mtn.page matches 1 if score @s mtn.buy matches 19 run function mtnpc:ui/act/harm_arrow
execute if score @s mtn.buy matches 102 run scoreboard players set @s mtn.page 2
execute if score @s mtn.page matches 2 if score @s mtn.buy matches 1 run function mtnpc:ui/act/steak
execute if score @s mtn.page matches 2 if score @s mtn.buy matches 4 run function mtnpc:ui/act/apple
execute if score @s mtn.page matches 2 if score @s mtn.buy matches 3 run function mtnpc:ui/act/lever
execute if score @s mtn.page matches 2 if score @s mtn.buy matches 17 run function mtnpc:ui/act/wind_charge
execute if score @s mtn.page matches 2 if score @s mtn.buy matches 16 run function mtnpc:ui/act/recall
execute if score @s mtn.page matches 2 if score @s mtn.buy matches 20 run function mtnpc:ui/act/blink
execute if score @s mtn.page matches 2 if score @s mtn.buy matches 21 run function mtnpc:ui/act/fishing_rod
execute if score @s mtn.page matches 2 if score @s mtn.buy matches 22 run function mtnpc:ui/act/escape_potion
execute if score @s mtn.buy matches 103 run scoreboard players set @s mtn.page 3
execute if score @s mtn.page matches 3 if score @s mtn.buy matches 8 run function mtnpc:ui/act/speed
execute if score @s mtn.page matches 3 if score @s mtn.buy matches 9 run function mtnpc:ui/act/haste
execute if score @s mtn.page matches 3 if score @s mtn.buy matches 10 run function mtnpc:ui/act/strength
execute if score @s mtn.page matches 3 if score @s mtn.buy matches 11 run function mtnpc:ui/act/resistance
execute if score @s mtn.page matches 3 if score @s mtn.buy matches 14 run function mtnpc:ui/act/vitality
execute if score @s mtn.page matches 3 if score @s mtn.buy matches 13 run function mtnpc:ui/act/backpack
execute if score @s mtn.page matches 3 if score @s mtn.buy matches 12 run function mtnpc:ui/act/smith_boost
function mtnpc:ui/text
