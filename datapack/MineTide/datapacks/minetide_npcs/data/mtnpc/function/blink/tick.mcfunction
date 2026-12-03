execute unless score #bl_round mtn.sys = #round mtg.match run function mtnpc:blink/reset
execute as @a[scores={mtn.bl_due=0..}] at @s run function mtnpc:blink/update
scoreboard players remove @a[scores={mtn.bl_repeat=1..}] mtn.bl_repeat 1
execute as @a[scores={mtn.bl_click=1..}] at @s run function mtnpc:blink/use
