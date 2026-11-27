execute unless function mtnpc:ui/access/forge_north run return run tellraw @s {"translate":"minetide.text.4ebe2e53833d","fallback":"请在己方铁匠面前操作。","color":"red","italic":false}
execute unless score @s mtn.job matches 1 run return 0
execute if score @s mtn.time matches 0.. run return run tellraw @s {"translate":"minetide.text.c0e4a2df5f36","fallback":"已确认的锻造订单可以在完工后右键领取。","color":"gold","italic":false}
scoreboard players set @s mtn.time -2
execute if score @s mtn.id = #north_owner mtn.sys run function mtnpc:forge/release_north
function mtnpc:forge/claim
