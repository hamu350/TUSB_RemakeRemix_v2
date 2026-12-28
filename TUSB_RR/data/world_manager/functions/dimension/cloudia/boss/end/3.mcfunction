#> world_manager:dimension/cloudia/boss/end/3

# ブロック設置
execute as @e[type=minecraft:armor_stand,tag=BossMarker.A,limit=1] at @s run fill ~2 ~2 ~2 ~-2 ~2 ~-2 netherite_block replace

schedule function world_manager:dimension/cloudia/boss/end/4 10t
