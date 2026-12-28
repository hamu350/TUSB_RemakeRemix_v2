#> world_manager:dimension/cloudia/boss/
#
# 深淵ノ王戦開始
#
# @within function world_manager:dimension/cloudia/

# 読み込みを強制
forceload add -1573 -133 -1565 -141

# boss用アマスタの召喚
kill @e[type=minecraft:armor_stand,tag=BossMarker.A]
summon minecraft:armor_stand ~ ~-4 ~ {Invisible:1b,Invulnerable:1b,Tags:["TypeCheaked","BossMarker.A"]}

fill ~1 ~ ~1 ~-1 ~1 ~-1 minecraft:air destroy
setblock ~ ~ ~ minecraft:bedrock replace

# phase1起動
data modify storage remake_remix: boss.shinen_king.phase set value 1

execute as @e[type=minecraft:armor_stand,tag=BossMarker.A,limit=1] at @s run function world_manager:dimension/cloudia/boss/1/
