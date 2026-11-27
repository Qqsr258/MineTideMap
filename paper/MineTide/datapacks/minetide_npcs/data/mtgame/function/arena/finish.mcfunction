function mtgate:match/reset
function mtgame:arena/corners
function mtgame:ore/reset
kill @e[type=minecraft:item,x=0,y=32,z=0,dx=127,dy=79,dz=127]
kill @e[type=minecraft:experience_orb,x=0,y=32,z=0,dx=127,dy=79,dz=127]
kill @e[type=minecraft:arrow,x=0,y=32,z=0,dx=127,dy=79,dz=127]
kill @e[type=minecraft:spectral_arrow,x=0,y=32,z=0,dx=127,dy=79,dz=127]
kill @e[type=minecraft:trident,x=0,y=32,z=0,dx=127,dy=79,dz=127]
kill @e[type=minecraft:potion,x=0,y=32,z=0,dx=127,dy=79,dz=127]
kill @e[type=minecraft:area_effect_cloud,x=0,y=32,z=0,dx=127,dy=79,dz=127]
kill @e[type=minecraft:firework_rocket,x=0,y=32,z=0,dx=127,dy=79,dz=127]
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
tellraw @a[tag=mtg.member] {"translate":"minetide.text.fd73eb30b592","fallback":"矿井已还原，可以选择下一局的队伍。","color":"yellow"}
