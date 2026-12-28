#> debug:dataget/block_spawner_data

execute as @s at @s run tellraw @s {"translate":"%1$s","with":[{"nbt":"SpawnData","block":"~ ~ ~"}]}
