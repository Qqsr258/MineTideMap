execute unless score #phase mtg.match matches 1 run return 0
execute unless score #practice mtg.match matches 0 run return 0
execute unless score #winner mtg.match matches 0..2 run return 0
execute unless data storage mtgame:rank journal.roster[0] run return 0
execute store result score #journal mtg.rank run data get storage mtgame:rank journal.round
execute unless score #journal mtg.rank = #round mtg.match run return 0
execute as @a[limit=1] run function mtach:journal/settle
function mtgame:rank/settle_next
function mtgame:rank/discard
function mtgame:rank/rebuild
