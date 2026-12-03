data modify storage mtgame:rank journal set value {roster:[]}
execute store result storage mtgame:rank journal.round int 1 run scoreboard players get #round mtg.match
execute as @a[tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.watch,team=mt_north] at @s if score @s mtg.round = #round mtg.match run function mtgame:rank/enroll {side:1}
execute as @a[tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.watch,team=mt_east] at @s if score @s mtg.round = #round mtg.match run function mtgame:rank/enroll {side:2}
