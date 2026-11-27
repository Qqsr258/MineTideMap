$execute positioned $(x) $(y) $(z) if predicate mttide:in_team_base run return 0
$execute if data storage mttide:field_columns current.c$(x)_$(z).y$(y) store result score #found mt.field run data get storage mttide:field_columns current.c$(x)_$(z).y$(y)
