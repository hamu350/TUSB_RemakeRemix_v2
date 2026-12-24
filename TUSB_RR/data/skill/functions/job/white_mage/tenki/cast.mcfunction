#> skill:job/white_mage/tenki/cast

scoreboard players set @a[distance=..15] HealCount 150
playsound minecraft:block.beacon.activate master @a[distance=..15] ~ ~ ~ 4 1.5 0
particle minecraft:end_rod ~ ~ ~ 0.5 0.5 0.5 0.1 30 force @a[distance=..15] 
summon minecraft:area_effect_cloud ~ ~4 ~ {NoGravity:1b,WaitTime:60,Color:16711680,Invulnerable:1b,Passengers:[{id:"minecraft:spawner_minecart",SpawnCount:2,Delay:10,MinSpawnDelay:10,MaxSpawnDelay:10,SpawnData:{entity:{id:"minecraft:potion",Item:{id:"minecraft:splash_potion",Count:1b,tag:{CustomPotionColor:16711680,CustomPotionEffects:[{Id:6,Amplifier:4b,Duration:1}]}}},custom_spawn_rules:{sky_light_limit:{min_inclusive:0,max_inclusive:15},block_light_limit:{min_inclusive:0,max_inclusive:15}}}}]}
