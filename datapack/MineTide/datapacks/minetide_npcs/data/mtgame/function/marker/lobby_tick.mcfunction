execute unless entity @s[tag=mtg.member,tag=mtg.play,tag=!mtg.watch] run return run function mtgame:marker/release
execute unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return run function mtgame:marker/release
function mtgame:marker/check
