$data modify storage mtgame:lobby_markers p$(id) set value {}
$execute unless items entity @s hotbar.8 *[minecraft:custom_data~{PublicBukkitValues:{"minetideshop:team_marker":1b}}] if items entity @s hotbar.8 * run data modify storage mtgame:lobby_markers p$(id).item set from entity @s Inventory[{Slot:8b}]
tag @s add mtg.lobby_marker
function mtgame:marker/issue
