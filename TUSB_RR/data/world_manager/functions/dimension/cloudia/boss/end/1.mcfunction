#> world_manager:dimension/cloudia/boss/end/1

# ブロック設置
execute as @e[type=minecraft:armor_stand,tag=BossMarker.A,limit=1] at @s run fill ~1 ~3 ~1 ~-1 ~3 ~-1 minecraft:purpur_block replace minecraft:air
execute as @e[type=minecraft:armor_stand,tag=BossMarker.A,limit=1] at @s run fill ~4 ~ ~4 ~-4 ~ ~-4 netherite_block replace

schedule function world_manager:dimension/cloudia/boss/end/2 10t
