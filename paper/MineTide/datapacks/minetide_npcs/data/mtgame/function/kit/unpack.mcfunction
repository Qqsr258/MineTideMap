$execute if data storage mtgame:personal p$(id).levels run function mtgame:kit/xp with storage mtgame:personal p$(id)
$data remove storage mtnpc:orders entries.p$(id)
$execute if data storage mtgame:personal p$(id).order run data modify storage mtnpc:orders entries.p$(id) set from storage mtgame:personal p$(id).order
scoreboard players reset @s mtn.job
$execute if data storage mtgame:personal p$(id).job store result score @s mtn.job run data get storage mtgame:personal p$(id).job
scoreboard players reset @s mtn.time
$execute if data storage mtgame:personal p$(id).time store result score @s mtn.time run data get storage mtgame:personal p$(id).time
scoreboard players reset @s mtn.kind
$execute if data storage mtgame:personal p$(id).kind store result score @s mtn.kind run data get storage mtgame:personal p$(id).kind
scoreboard players reset @s mtn.price
$execute if data storage mtgame:personal p$(id).price store result score @s mtn.price run data get storage mtgame:personal p$(id).price
$data remove storage mtgame:personal p$(id)
