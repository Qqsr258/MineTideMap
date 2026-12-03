execute unless score @s mtn.ref_round = #round mtg.match run return 0
execute unless score #elapsed mtg.match < @s mtn.ref_end run return 0
return run function mtnpc:recall/eligible
