execute if score #lock mt.edit matches 1 run return run tellraw @s {"translate":"minetide.ui.editing","fallback":"Map editing in progress","color":"yellow"}
scoreboard players operation #build mt.maps = #next mt.maps
scoreboard players set #cleared mt.maps 0
scoreboard players set #cancel mt.maps 0

scoreboard players set #ready mt.edit 0
