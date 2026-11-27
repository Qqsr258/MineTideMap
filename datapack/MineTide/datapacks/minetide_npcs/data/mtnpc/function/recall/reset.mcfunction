execute as @a[scores={mtn.recall=1..}] run function mtnpc:recall/release
scoreboard players reset * mtn.recall
scoreboard players reset * mtn.recall_seen
scoreboard players reset * mtn.recall_use
scoreboard players reset * mtn.rc_click
data modify storage mtnpc:recall origins set value {}
scoreboard players operation #rc_round mtn.sys = #round mtg.match
