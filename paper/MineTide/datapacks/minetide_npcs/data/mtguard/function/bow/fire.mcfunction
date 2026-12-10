$summon minecraft:item_display ^ ^ ^0.3 {Tags:["mtguard.shot","mtguard.new","mtguard.shot.$(post)"],teleport_duration:1,item:{id:"minecraft:arrow",count:1},item_display:"fixed",transformation:{translation:[0f,0f,0f],scale:[0.7f,0.7f,0.7f],left_rotation:[0f,0.707107f,0f,0.707107f],right_rotation:[0f,0f,-0.382683f,0.92388f]}}
tp @e[tag=mtguard.new,limit=1] ^ ^ ^0.3 ~ ~
scoreboard players operation @e[tag=mtguard.new,limit=1] mtguard.id = @a[tag=mtguard.target,limit=1] mtguard.id
scoreboard players set @e[tag=mtguard.new,limit=1] mtguard.life 100
tag @e[tag=mtguard.new] remove mtguard.new
playsound minecraft:entity.skeleton.shoot hostile @a[distance=..24] ~ ~ ~ 1 0.9
