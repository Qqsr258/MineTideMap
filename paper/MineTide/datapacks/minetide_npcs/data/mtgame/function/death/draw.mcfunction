data modify storage mtgame:gear_risk draw.index set value 0
$execute if score #last mtg.match matches 1.. store result storage mtgame:gear_risk draw.index int 1 run random value 0..$(last)
function mtgame:death/choose with storage mtgame:gear_risk draw
