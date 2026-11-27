$data modify storage mtgame:personal p$(id) set value {}
$data modify storage mtgame:personal p$(id).items set from entity @s Inventory
$execute store result storage mtgame:personal p$(id).levels int 1 run experience query @s levels
$execute store result storage mtgame:personal p$(id).points int 1 run experience query @s points
$execute if data storage mtnpc:orders entries.p$(id) run data modify storage mtgame:personal p$(id).order set from storage mtnpc:orders entries.p$(id)
$data remove storage mtnpc:orders entries.p$(id)
$execute if score @s mtn.job = @s mtn.job store result storage mtgame:personal p$(id).job int 1 run scoreboard players get @s mtn.job
$execute if score @s mtn.time = @s mtn.time store result storage mtgame:personal p$(id).time int 1 run scoreboard players get @s mtn.time
$execute if score @s mtn.kind = @s mtn.kind store result storage mtgame:personal p$(id).kind int 1 run scoreboard players get @s mtn.kind
$execute if score @s mtn.price = @s mtn.price store result storage mtgame:personal p$(id).price int 1 run scoreboard players get @s mtn.price
scoreboard players reset @s mtn.job
scoreboard players reset @s mtn.time
scoreboard players reset @s mtn.kind
scoreboard players reset @s mtn.price
