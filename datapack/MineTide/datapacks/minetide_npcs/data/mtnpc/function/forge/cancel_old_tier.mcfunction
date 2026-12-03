scoreboard players set @s mtn.time -2
execute if score @s mtn.id = #north_owner mtn.sys run function mtnpc:forge/release_north
execute if score @s mtn.id = #east_owner mtn.sys run function mtnpc:forge/release_east
tellraw @s {"translate":"minetide.text.f7a2433f7d94","fallback":"这件装备已达到对应的附魔上限。","color":"gold","italic":false}
