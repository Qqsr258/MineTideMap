$execute unless data storage mtgame:rank journal.roster[{uuid:$(uuid)}].kills run return 0
$execute store result score #delta mtg.rank run data get storage mtgame:rank journal.roster[{uuid:$(uuid)}].kills
scoreboard players add #delta mtg.rank 1
$execute store result storage mtgame:rank journal.roster[{uuid:$(uuid)}].kills int 1 run scoreboard players get #delta mtg.rank
function mtach:pvp/kill
