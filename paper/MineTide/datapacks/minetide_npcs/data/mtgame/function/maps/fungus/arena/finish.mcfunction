kill @e[tag=mtf.cart]
function mtgate:match/reset
function mtgame:arena/corners
data remove storage mtnpc:shaft furnishings
function mtgame:ore/reset
function mtgame:arena/clear_arrows
kill @e[type=minecraft:item,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[type=minecraft:experience_orb,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[type=minecraft:trident,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[type=minecraft:potion,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[type=minecraft:area_effect_cloud,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[type=minecraft:firework_rocket,x=0,y=32,z=0,dx=159,dy=95,dz=159]
function mtengine:clear
function mtgame:match/return_pending
scoreboard players add #round mtg.match 1
scoreboard players set #north mtn.iron 0
scoreboard players set #north mtn.gold 0
scoreboard players set #north mtn.diamond 0
scoreboard players set #north mtn.emerald 0
scoreboard players set #east mtn.iron 0
scoreboard players set #east mtn.gold 0
scoreboard players set #east mtn.diamond 0
scoreboard players set #east mtn.emerald 0
scoreboard players set #elapsed mtg.match 0
scoreboard players set #practice mtg.match 0
scoreboard players set #phase mtg.match 0
function mtgame:death/disable
function mtgame:arena/release
tellraw @a[tag=mtg.member] {"translate":"minetide.text.fd73eb30b592","fallback":"矿井已还原，可以选择下一局的队伍。","color":"yellow"}
