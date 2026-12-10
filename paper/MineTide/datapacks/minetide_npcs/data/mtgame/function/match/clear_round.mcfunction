function mtnpc:market/end_round
scoreboard players set #asym_round mtg.match 0
scoreboard players reset * mtg.guard
function mtgame:recovery/reset
function mtgame:arena/clear_arrows
execute as @a[tag=mtg.kitted] run function mtgame:match/clear_player
