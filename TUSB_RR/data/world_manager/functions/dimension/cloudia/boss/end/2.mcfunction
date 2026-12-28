#> world_manager:dimension/cloudia/boss/end/2

# ブロック設置
execute as @e[type=minecraft:armor_stand,tag=BossMarker.A,limit=1] at @s run fill ~3 ~1 ~3 ~-3 ~1 ~-3 netherite_block replace

schedule function world_manager:dimension/cloudia/boss/end/3 10t
