execute unless function mtnpc:ui/access/forge_north run return run tellraw @s {"translate":"minetide.text.4ebe2e53833d","fallback":"请在己方铁匠面前操作。","color":"red","italic":false}
execute if score @s mtn.cool matches 1.. run return 0
scoreboard players set @s mtn.cool 4
execute if score @s mtn.job matches 1..2 unless score @s mtn.job matches 1 run return run tellraw @s {"translate":"minetide.text.e249777f5f5b","fallback":"你的装备在另一翼的铁匠处。","color":"gold","italic":false}
execute if score @s mtn.job matches 1..2 if score @s mtn.time matches -2..0 unless score @s mtn.time matches -1 run return run function mtnpc:forge/claim
execute if score @s mtn.job matches 1..2 if score @s mtn.time matches 1.. run return 0
execute unless score #match mtn.sys matches 1 run return run tellraw @s {"translate":"minetide.text.c06a49bac307","fallback":"本局已结束。","color":"gold","italic":false}
execute if score #north_owner mtn.sys matches 1.. unless score @s mtn.id = #north_owner mtn.sys run return run tellraw @s {"translate":"minetide.text.615ec33ab9f5","fallback":"这座铁砧正在处理另一位队员的装备。","color":"yellow","italic":false}
execute if score @s mtn.job matches 1 if score @s mtn.time matches -1 run return run function mtnpc:forge/confirm
execute unless items entity @s weapon.mainhand * run return run tellraw @s {"translate":"minetide.text.0daa013fc6c7","fallback":"手持装备右键升级材质或强化重锤，潜行右键附魔。","color":"gold","italic":false}
execute if predicate mtnpc:bank/sneaking run return run function mtnpc:forge/diamond
function mtnpc:forge/basic
