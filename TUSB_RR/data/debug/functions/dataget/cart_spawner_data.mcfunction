#> debug:datagetspawner

execute as @s at @s run tellraw @s {"translate":"$s","with":[{"nbt":"SpawnData","entity":"@e[type=spawner_minecart,limit=1,sort=nearest]","interpret": true},{"text":"\nDelay:"},{"nbt":"Delay","entity":"@s"},{"text":"\nMin-Max:"},{"nbt":"MinSpawnDelay","entity":"@s"},{"text":" - "},{"nbt":"MaxSpawnDelay","entity":"@s"},{"text":"\nSpawnCount:"},{"nbt":"SpawnCount","entity":"@s"},{"text":"\nSpawnRange:"},{"nbt":"SpawnRange","entity":"@s"},{"text":"\nRequiredPlayerRenge:"},{"nbt":"RequiredPlayerRange","entity":"@s"}]}
