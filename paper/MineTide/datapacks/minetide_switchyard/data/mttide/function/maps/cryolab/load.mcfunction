function mttide:field/load
scoreboard objectives add mt.node dummy
scoreboard objectives add mt.guard dummy
scoreboard objectives add mt.glide dummy
scoreboard objectives add mt.wave dummy
scoreboard objectives add mt.vec dummy
scoreboard objectives add mt.hold dummy
scoreboard objectives add mt.id dummy
scoreboard objectives add mt.from dummy
scoreboard objectives add mt.phase dummy
scoreboard objectives add mt.leg dummy
scoreboard objectives add mt.i dummy
scoreboard objectives add mt.dir dummy
scoreboard objectives add mt.len dummy
scoreboard objectives add mt.clear dummy
scoreboard objectives add mt.level dummy
scoreboard objectives add mt.recv dummy
scoreboard objectives add mt.x dummy
scoreboard objectives add mt.y dummy
scoreboard objectives add mt.z dummy
scoreboard objectives add mt.stall dummy
scoreboard objectives add mt.hit dummy
scoreboard objectives add mt.tier dummy
team add mt_wave_path
team modify mt_wave_path collisionRule never
team modify mt_wave_path nametagVisibility never
scoreboard players set #native_body mt.vec 0
scoreboard players set #native_frame mt.vec 0
scoreboard players set #retry_frame mt.vec 0
bossbar add mttide:cycle {"translate":"minetide.text.62b1f6775929","fallback":"怪潮"}
function mttide:hud/hide
scoreboard players set #second mt.vec 20
execute unless score #period mt.wave matches 1.. run scoreboard players set #period mt.wave 1800
function mttide:pursuit/load
execute unless score #init mt.wave matches 1 run function mttide:world/init
scoreboard players set #speed mt.vec 185
scoreboard players set #neg mt.vec -1
scoreboard players set #two mt.vec 2
scoreboard players set #three mt.vec 3
scoreboard players set #minute mt.vec 1200
scoreboard players set #tier mt.wave 0
execute if score #active mt.wave matches 1 in minecraft:overworld positioned 0 64 0 run function mttide:world/resume
