#> debug:dataget/cart_spawner_data

execute as @s at @s run tellraw @s {"translate":"%1$s","with":[{"nbt":"SpawnData","entity":"@e[type=spawner_minecart,limit=1,sort=nearest]"}]}
