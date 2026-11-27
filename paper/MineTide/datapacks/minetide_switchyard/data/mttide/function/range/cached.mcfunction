$execute if data storage mttide:range cache."$(x)_$(y)_$(z)_$(pid)" run return run data get storage mttide:range cache."$(x)_$(y)_$(z)_$(pid)"
$execute store result storage mttide:range cache."$(x)_$(y)_$(z)_$(pid)" int 1 store result score #result mt.range run function mttide:range/search
return run scoreboard players get #result mt.range
