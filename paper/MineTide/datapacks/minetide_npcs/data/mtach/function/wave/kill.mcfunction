advancement revoke @s only mtach:wave/kill
execute unless function mtach:player/ensure_round run return 0
scoreboard players add @s mtach.swept 1
function mtach:progress/swept
