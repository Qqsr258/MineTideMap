scoreboard players set #cleared mt.maps 1
schedule clear mtgame:containers/chunk_2_1
schedule clear mtgame:containers/chunk_2_3
schedule clear mtgame:containers/chunk_3_1
schedule clear mtgame:containers/chunk_3_2
schedule clear mtgame:containers/chunk_5_3
schedule clear mtgame:containers/chunk_5_4
schedule clear mtgame:containers/chunk_6_4
schedule clear mtgame:containers/chunk_6_5
schedule clear mtgame:ore/restore_pending
schedule clear mtnpc:screen/radar/refresh
execute if score #active mt.maps matches 2 run function mtguard:reset
function mtnpc:watch/reset
kill @e[type=!minecraft:villager,tag=mtn.station,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtn.screen,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtn.shelf,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtn.wave_pin,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtn.wind_ear,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtn.watch,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtgate.panel,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtgate.shaft_label,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtroller.panel.0,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtroller.panel.1,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtguard.guard,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtguard.shot,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtn.visual.north,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtn.visual.east,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[tag=mtn.forge_fx,x=0,y=32,z=0,dx=159,dy=95,dz=159]
execute if score #active mt.maps matches 1 run function mtengine:remove_1
execute if score #active mt.maps matches 2 run function mtengine:remove_2
scoreboard players set #rim mt.maps 0
execute if score #active mt.maps matches 3 run scoreboard players set #rim mt.maps 1
kill @e[tag=mtf.cart]
kill @e[tag=mtf.display]

execute if score #active mt.maps matches 4 run function mtengine:remove_3
execute if score #active mt.maps matches 5 run function mtengine:remove_4
execute if score #active mt.maps matches 6 run function mtengine:remove_5
