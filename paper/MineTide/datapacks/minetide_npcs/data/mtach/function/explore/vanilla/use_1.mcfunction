advancement revoke @s only mtach:explore/vanilla/use_1
execute if score #gui mtn.sys matches 1.. run return 0
execute unless score #button_round mta.buttons = #round mtg.match run return 0
execute unless score #arm1 mta.buttons matches 1 run return 0
scoreboard players set #arm1 mta.buttons 0
function mtach:explore/press {button:1}
