execute anchored eyes positioned ^ ^ ^ summon minecraft:marker run tag @s add mt_bow_eye
tag @a[tag=mt_ready,distance=..12] add mt_bow_candidate
function mttide:archer/choose
tag @a[tag=mt_bow_candidate] remove mt_bow_candidate
kill @e[type=minecraft:marker,tag=mt_bow_eye,distance=..16,limit=1]
