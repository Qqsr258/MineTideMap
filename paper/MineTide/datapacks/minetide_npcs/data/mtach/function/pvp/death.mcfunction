# Called once when deathCount starts the game's revive timer, before spectator mode.
execute unless function mtach:player/ensure_participant run return 0
scoreboard players operation @s mtach.deaths += @s mtg.deaths
scoreboard players operation @s mt.best_death > @s mtach.deaths
execute if score @s mtach.deaths matches 15.. run tag @s add mtach.earn.haunting_the_mine
function mtach:explore/death
