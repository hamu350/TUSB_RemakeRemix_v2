#> skill:job/summoner/abyss/summon

# たらい召喚
summon minecraft:falling_block ~ ~ ~ {BlockState:{Name:"minecraft:obsidian"},Time:1,DropItem:false,HurtEntities:false,FallHurtMax:25,FallHurtAmount:25f,FallDistance:1f,Tags:[abyss,Tarai]}
execute as @e[distance=0,tag=Abyss] run data merge entity @s {BlockState:{Name:"minecraft:lily_pad"},Tags:[Abyss,Tarai]}
