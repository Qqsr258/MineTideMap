$execute store result score #pool mt.field run data get storage mttide:field_policy s$(src)[$(mask)][$(page)]
$execute store success score #flat mt.field if data storage mttide:field_exits flat.s$(src)
