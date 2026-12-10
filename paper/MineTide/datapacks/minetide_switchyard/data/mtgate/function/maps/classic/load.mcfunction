scoreboard objectives add mt.gate dummy
scoreboard objectives add mt.tool trigger
scoreboard objectives add mt.status trigger
scoreboard objectives add mtg.cool dummy
scoreboard objectives add mtg.issue dummy
scoreboard objectives add mtg.sys dummy
scoreboard objectives add mtg.work dummy
scoreboard objectives add mtg.panel dummy
scoreboard objectives add mtg.rev dummy
scoreboard objectives add mtg.beat dummy
scoreboard objectives add mtg.last dummy
execute unless score #na mt.gate matches 0..1 run scoreboard players set #na mt.gate 1
scoreboard players set #na mtg.sys 0
scoreboard players add #na mtg.rev 0
execute unless score #nb mt.gate matches 0..1 run scoreboard players set #nb mt.gate 0
scoreboard players set #nb mtg.sys 0
scoreboard players add #nb mtg.rev 0
execute unless score #ea mt.gate matches 0..1 run scoreboard players set #ea mt.gate 1
scoreboard players set #ea mtg.sys 0
scoreboard players add #ea mtg.rev 0
execute unless score #eb mt.gate matches 0..1 run scoreboard players set #eb mt.gate 0
scoreboard players set #eb mtg.sys 0
scoreboard players add #eb mtg.rev 0
execute as @a[scores={mtg.work=1..}] run function mtgate:work/cancel
scoreboard players add #clock mtg.sys 2
scoreboard players set #pulse mtg.sys 19
