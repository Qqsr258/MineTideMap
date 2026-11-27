execute unless score #rc_round mtn.sys = #round mtg.match run function mtnpc:recall/reset
scoreboard players operation #rc_prev mtn.sys = #elapsed mtg.match
scoreboard players remove #rc_prev mtn.sys 1
execute as @a[scores={mtn.recall=1..}] at @s run function mtnpc:recall/update
scoreboard players remove @a[scores={mtn.recall_use=1..}] mtn.recall_use 1
execute as @a[scores={mtn.rc_click=1..}] at @s run function mtnpc:recall/use
