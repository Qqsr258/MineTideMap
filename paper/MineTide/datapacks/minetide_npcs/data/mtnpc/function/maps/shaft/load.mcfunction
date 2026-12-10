gamerule sendCommandFeedback false
scoreboard objectives add mtn.sys dummy
scoreboard objectives add mtn.job dummy
scoreboard objectives add mtn.time dummy
scoreboard objectives add mtn.rate dummy
scoreboard objectives add mtn.kind dummy
scoreboard objectives add mtn.id dummy
scoreboard objectives add mtn.cool dummy
scoreboard objectives add mtn.price dummy
execute unless data storage mtnpc:orders entries run data modify storage mtnpc:orders entries set value {}
team add mtn.stations
team modify mtn.stations collisionRule never
scoreboard players set #pulse mtn.sys 19
function mtnpc:recall/load
function mtnpc:blink/load
function mtnpc:wind/load
scoreboard players reset c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys
scoreboard players reset e11cfcdd-f5f3-57b7-b9ba-94599290e6ef mtn.sys
execute in minecraft:overworld run function mtnpc:stations/restrict
function mtnpc:market/load
function mtnpc:screen/radar/load
