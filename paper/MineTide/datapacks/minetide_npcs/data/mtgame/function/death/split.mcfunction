data modify storage mtgame:death item set from storage mtgame:death stacks[0]
data remove storage mtgame:death stacks[0]
execute store result score #keep mtg.match run data get storage mtgame:death item.count
scoreboard players operation #take mtg.match = #keep mtg.match
scoreboard players operation #take mtg.match < #drop mtg.match
scoreboard players operation #keep mtg.match -= #take mtg.match
function mtgame:death/mineral_slot with storage mtgame:death item
data remove storage mtgame:death item.Slot
execute store result storage mtgame:death item.count int 1 run scoreboard players get #take mtg.match
function mtgame:death/spill with storage mtgame:death
scoreboard players operation #drop mtg.match -= #take mtg.match
execute if score #drop mtg.match matches 1.. if data storage mtgame:death stacks[0] run function mtgame:death/split
