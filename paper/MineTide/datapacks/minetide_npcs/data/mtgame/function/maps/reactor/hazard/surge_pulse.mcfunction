execute in mtarena:reactor run particle minecraft:flame 63.5 69.4 63.5 11.5 0.6 11.5 0.05 105 force
execute in mtarena:reactor run particle minecraft:lava 63.5 69.2 63.5 11.0 0.4 11.0 0.06 55 force
execute in mtarena:reactor positioned 63.5 70 63.5 run playsound minecraft:block.blastfurnace.fire_crackle ambient @a[distance=..52] ~ ~ ~ 1.0 0.75
execute in mtarena:reactor run particle minecraft:flame 76.5 69.2 48.5 0.5 1.2 0.5 0.04 18 force
execute in mtarena:reactor positioned 76.5 69.0 48.5 as @a[tag=mtg.play,gamemode=!spectator,distance=..1.8] at @s run function mtgame:maps/reactor/hazard/melt_hit
execute in mtarena:reactor run particle minecraft:flame 51.5 69.2 79.5 0.5 1.2 0.5 0.04 18 force
execute in mtarena:reactor positioned 51.5 69.0 79.5 as @a[tag=mtg.play,gamemode=!spectator,distance=..1.8] at @s run function mtgame:maps/reactor/hazard/melt_hit
