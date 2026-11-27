execute store result score #north mtg.match if entity @a[tag=mtg.member,tag=mtg.play,team=mt_north]
execute store result score #east mtg.match if entity @a[tag=mtg.member,tag=mtg.play,team=mt_east]
scoreboard players operation #total mtg.match = #north mtg.match
scoreboard players operation #total mtg.match += #east mtg.match
