scoreboard objectives add mtguard.left minecraft.custom:minecraft.leave_game
scoreboard objectives add mtguard.id dummy
scoreboard objectives add mtguard.work dummy
scoreboard objectives add mtguard.pace dummy
scoreboard objectives add mtguard.node dummy
scoreboard objectives add mtguard.dir dummy
scoreboard objectives add mtguard.cool dummy
scoreboard objectives add mtguard.life dummy
scoreboard objectives add mtguard.nw dummy
scoreboard objectives add mtguard.ne dummy
scoreboard objectives add mtguard.sw dummy
scoreboard objectives add mtguard.se dummy
scoreboard objectives add mtguard.lnw dummy
scoreboard objectives add mtguard.lne dummy
scoreboard objectives add mtguard.lsw dummy
scoreboard objectives add mtguard.lse dummy
scoreboard players add #serial mtguard.id 0
team add mt_sentinels
team modify mt_sentinels collisionRule never
team modify mt_sentinels nametagVisibility never
function mtguard:nav/load
execute in minecraft:overworld run function mtguard:reset
execute in minecraft:overworld run function mtguard:ensure
