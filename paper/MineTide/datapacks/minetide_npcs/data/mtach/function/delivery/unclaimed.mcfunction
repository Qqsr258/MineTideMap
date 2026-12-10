advancement revoke @s only mtach:delivery/unclaimed
# Vanilla can notify the inventory before it notifies the real pickup. Allow that pickup to sign first.
tag @s add mtach.raw_delivery
schedule function mtach:delivery/cleanup 1t replace
