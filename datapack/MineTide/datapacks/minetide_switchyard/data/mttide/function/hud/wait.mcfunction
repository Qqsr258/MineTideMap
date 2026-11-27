bossbar set mttide:cycle color blue
execute store result bossbar mttide:cycle max run scoreboard players get #period mt.wave
execute store result bossbar mttide:cycle value run scoreboard players get #wait mt.wave
scoreboard players operation #seconds mt.wave = #wait mt.wave
scoreboard players add #seconds mt.wave 19
scoreboard players operation #seconds mt.wave /= #second mt.vec
execute unless score #cool mt.wave matches 1.. run return run bossbar set mttide:cycle name [{"translate":"minetide.text.649a75185e51","fallback":"下轮怪潮　"},{"score":{"name":"#seconds","objective":"mt.wave"},"color":"gold"},{"translate":"minetide.text.d9ad5055c354","fallback":" 秒"}]
scoreboard players operation #cool_s mt.wave = #cool mt.wave
scoreboard players add #cool_s mt.wave 19
scoreboard players operation #cool_s mt.wave /= #second mt.vec
bossbar set mttide:cycle name [{"translate":"minetide.text.649a75185e51","fallback":"下轮怪潮　"},{"score":{"name":"#seconds","objective":"mt.wave"},"color":"gold"},{"translate":"minetide.text.d9ad5055c354","fallback":" 秒"},{"translate":"minetide.text.4a0c91860012","fallback":"　·　放潮台复位 "},{"score":{"name":"#cool_s","objective":"mt.wave"},"color":"gold"},{"translate":"minetide.text.d9ad5055c354","fallback":" 秒"}]
