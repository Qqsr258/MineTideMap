execute unless dimension minecraft:overworld run return 0
function mttide:world/reset
execute as @a[scores={mtg.work=1..}] run function mtgate:work/cancel
scoreboard players reset * mtg.work
scoreboard players reset * mtg.panel
scoreboard players reset * mtg.rev
scoreboard players reset * mtg.beat
scoreboard players reset * mtg.last
scoreboard players reset * mtg.cool
scoreboard players reset * mtg.issue
scoreboard players reset * mt.tool
scoreboard players reset * mt.status
scoreboard players set #repeat mtg.sys 0
scoreboard players set #clock mtg.sys 0
scoreboard players set #site mtg.sys 0
scoreboard players set #pulse mtg.sys 19
scoreboard players set #na mt.gate 1
scoreboard players set #na mtg.rev 0
scoreboard players set #na mtg.sys 0
function mtgate:sync/na
scoreboard players set #nb mt.gate 0
scoreboard players set #nb mtg.rev 0
scoreboard players set #nb mtg.sys 0
function mtgate:sync/nb
scoreboard players set #ea mt.gate 1
scoreboard players set #ea mtg.rev 0
scoreboard players set #ea mtg.sys 0
function mtgate:sync/ea
scoreboard players set #eb mt.gate 0
scoreboard players set #eb mtg.rev 0
scoreboard players set #eb mtg.sys 0
function mtgate:sync/eb
function mtroller:match/reset
