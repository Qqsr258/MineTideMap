execute if score #phase mtg.match matches 1 run scoreboard players add #phase_tick mt.col_clk 1
execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 600.. run scoreboard players set #phase_tick mt.col_clk 0
execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 1 run function mtgame:maps/collider/hazard/phase_nw
execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 151 run function mtgame:maps/collider/hazard/phase_ne
execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 301 run function mtgame:maps/collider/hazard/phase_se
execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 451 run function mtgame:maps/collider/hazard/phase_sw
execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 1..150 as @a[tag=mtg.play,gamemode=!spectator,x=32,y=68,z=32,dx=32,dy=6,dz=32] run effect give @s minecraft:speed 2 0 true
execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 151..300 as @a[tag=mtg.play,gamemode=!spectator,x=64,y=68,z=32,dx=32,dy=6,dz=32] run effect give @s minecraft:speed 2 0 true
execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 301..450 as @a[tag=mtg.play,gamemode=!spectator,x=64,y=68,z=64,dx=32,dy=6,dz=32] run effect give @s minecraft:speed 2 0 true
execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 451..599 as @a[tag=mtg.play,gamemode=!spectator,x=32,y=68,z=64,dx=32,dy=6,dz=32] run effect give @s minecraft:speed 2 0 true
execute if score #phase mtg.match matches 1 if score #phase_tick mt.col_clk matches 590 run function mtgame:maps/collider/hazard/cherenkov_pulse
