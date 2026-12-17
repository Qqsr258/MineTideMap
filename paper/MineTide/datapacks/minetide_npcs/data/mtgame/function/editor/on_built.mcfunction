scoreboard players set #op mtg.match 0
scoreboard players set #phase mtg.match 0
scoreboard players set #apply_edits mtg.match 1
function mtgame:arena/release
execute as @a[tag=mtg.editor] run function mtgame:editor/arrive
