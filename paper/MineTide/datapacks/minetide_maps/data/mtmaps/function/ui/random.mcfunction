execute unless score #phase mtg.match matches 0 run return run tellraw @s {"translate":"minetide.mapmenu.locked","fallback":"只能在大厅准备阶段切换地图","color":"yellow"}
execute unless dimension minecraft:overworld run return 0
execute unless entity @s[x=0,y=139,z=0,dx=100,dy=26,dz=96] run return 0
scoreboard players set #choice mt.maps 3
function mtmaps:ui/paint
playsound minecraft:ui.button.click player @s ~ ~ ~ 0.4 1
