#> debug:dataget/block_spawner_nbt

execute as @s at @s run tellraw @s {"translate":"%1$s%2$s%3$s%4$s%5$s%6$s%7$s%8$s%9$s%10$s%11$s%12$s","with":[{"text":"\nDelay:"},{"nbt":"Delay","block": "~ ~ ~"},{"text":"\nMin-Max:"},{"nbt":"MinSpawnDelay","block": "~ ~ ~"},{"text":" - "},{"nbt":"MaxSpawnDelay","block": "~ ~ ~"},{"text":"\nSpawnCount:"},{"nbt":"SpawnCount","block": "~ ~ ~"},{"text":"\nSpawnRange:"},{"nbt":"SpawnRange","block": "~ ~ ~"},{"text":"\nRequiredPlayerRenge:"},{"nbt":"RequiredPlayerRange","block": "~ ~ ~"}]}
execute if data entity @e[type=spawner_minecart,limit=1,sort=nearest] SpawnPotentials[{}] run tellraw @s "Once: true"
execute unless data entity @e[type=spawner_minecart,limit=1,sort=nearest] SpawnPotentials[{}] run tellraw @s "Once: false"
