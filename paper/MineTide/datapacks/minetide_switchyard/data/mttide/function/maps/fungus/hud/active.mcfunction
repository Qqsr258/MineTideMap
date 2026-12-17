bossbar set mttide:cycle color red
execute store result bossbar mttide:cycle max run scoreboard players get #total mt.wave
scoreboard players operation #left mt.wave = #pending mt.wave
scoreboard players operation #left mt.wave += #alive mt.wave
execute store result bossbar mttide:cycle value run scoreboard players get #left mt.wave
scoreboard players operation #seconds mt.wave = #age mt.wave
scoreboard players operation #seconds mt.wave /= #second mt.vec
bossbar set mttide:cycle name [{"text":"N ⇄   S ↗↖   "},{"score":{"name":"#left","objective":"mt.wave"},"color":"gold"},{"text":"/"},{"score":{"name":"#total","objective":"mt.wave"},"color":"gold"},{"translate":"minetide.text.ca6d0776c6d6","fallback":" 只　·　"},{"score":{"name":"#seconds","objective":"mt.wave"},"color":"gold"},{"translate":"minetide.text.d9ad5055c354","fallback":" 秒"}]
