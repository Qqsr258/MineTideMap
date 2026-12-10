$execute unless data storage mtach:delivery source{team:"$(team)",round:$(round)} run return 0
$execute if data storage mtach:delivery source{victim:$(owner)} run return 0
data modify storage mtach:delivery slot.payload.mtach_delivery set from storage mtach:delivery player
