execute in mtarena:reactor if loaded 62 70 62 run fill 62 70 62 65 76 65 minecraft:air
execute in mtarena:reactor if loaded 62 69 62 run fill 62 69 62 65 69 65 minecraft:magma_block
execute in mtarena:reactor positioned 63.5 69.5 63.5 run playsound minecraft:entity.warden.heartbeat hostile @a[distance=..68] ~ ~ ~ 1.0 0.9
execute in mtarena:reactor positioned 63.5 69.5 63.5 run playsound minecraft:block.lava.pop hostile @a[distance=..68] ~ ~ ~ 1.0 0.65
execute in mtarena:reactor run particle minecraft:lava 63.5 69.25 63.5 3.6 0.25 3.6 0.08 110 force
execute in mtarena:reactor run particle minecraft:landing_lava 63.5 69.2 63.5 9.5 0.2 9.5 0.04 140 force
execute in mtarena:reactor run particle minecraft:flame 63.5 69.3 63.5 8.5 0.35 8.5 0.04 85 force
