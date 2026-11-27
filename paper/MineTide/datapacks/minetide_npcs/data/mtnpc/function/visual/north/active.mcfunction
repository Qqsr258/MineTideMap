execute unless entity 792828b8-0475-55d9-81f0-9ae09a04bddb run function mtnpc:visual/north/spawn_item
execute unless entity c0bd9703-4457-5c9e-9f8b-3f40791b10b1 run function mtnpc:visual/north/spawn_label
data modify entity 792828b8-0475-55d9-81f0-9ae09a04bddb item set from storage mtnpc:anvils north.item
execute unless score #north_state mtn.sys matches 2 if entity b4fee227-0495-5317-8aeb-f783d0e1673f run kill b4fee227-0495-5317-8aeb-f783d0e1673f
execute if score #north_state mtn.sys matches 1 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 11 run function mtnpc:visual/north/preview
execute if score #north_state mtn.sys matches 2 run function mtnpc:visual/north/working
execute if score #north_state mtn.sys matches 3 unless score c0bd9703-4457-5c9e-9f8b-3f40791b10b1 mtn.sys matches 12 run function mtnpc:visual/north/ready
