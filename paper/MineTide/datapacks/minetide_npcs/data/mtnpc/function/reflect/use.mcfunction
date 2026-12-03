advancement revoke @s only mtnpc:reflect/use
execute if entity @s[gamemode=creative] run return 0
execute unless function mtnpc:recall/eligible run return run scoreboard players add @s mtn.ref_refund 1
execute unless function mtnpc:reflect/available run return run scoreboard players add @s mtn.ref_refund 1
scoreboard players operation @s mtn.ref_round = #round mtg.match
scoreboard players operation @s mtn.ref_end = #elapsed mtg.match
scoreboard players add @s mtn.ref_end 40
function mtnpc:item_hud/show
tellraw @s {"translate":"minetide.text.f11ddeaea1e5","fallback":"反伤已开启，持续 2 秒。","color":"aqua"}
