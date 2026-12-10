scoreboard players operation #remaining mtn.sys = #deadline mtg.match
scoreboard players operation #remaining mtn.sys -= #elapsed mtg.match
execute if score #remaining mtn.sys matches 0..200 run scoreboard players set #wire mtn.sys 1
