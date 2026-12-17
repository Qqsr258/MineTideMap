function mtgate:match/reset
function mtroller:match/reset
function mtgame:arena/corners
function mtgame:ore/reset
function mtgame:arena/clear_arrows
kill @e[type=minecraft:item,x=-32,y=32,z=-32,dx=191,dy=94,dz=191]
kill @e[type=minecraft:experience_orb,x=-32,y=32,z=-32,dx=191,dy=94,dz=191]
kill @e[type=minecraft:trident,x=-32,y=32,z=-32,dx=191,dy=94,dz=191]
kill @e[type=minecraft:potion,x=-32,y=32,z=-32,dx=191,dy=94,dz=191]
kill @e[type=minecraft:area_effect_cloud,x=-32,y=32,z=-32,dx=191,dy=94,dz=191]
kill @e[type=minecraft:firework_rocket,x=-32,y=32,z=-32,dx=191,dy=94,dz=191]
execute as @a[tag=mtg.kitted] at @s run function mtgame:kit/leave
scoreboard players add #round mtg.match 1
execute as @a[tag=mtg.member] run function mtgame:lobby/return
function mtnpc:market/start_round
function mtnpc:market/end_round
scoreboard players set #elapsed mtg.match 0
scoreboard players set #practice mtg.match 0
scoreboard players set #phase mtg.match 0
function mtgame:death/disable
function mtgame:arena/release
tellraw @a[tag=mtg.member] {"text":"[量子对撞环] 赛场已还原，可选择下一局队伍或切换地图。","color":"yellow"}
