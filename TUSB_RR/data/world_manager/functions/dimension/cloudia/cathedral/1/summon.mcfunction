#> world_manager:dimension/cloudia/cathedral/1/summon
#
# 
#
# @within function world_manager:dimension/cloudia/cathedral/1/

# スポナーブロックに置き換え
fill ~4 ~ ~4 ~-4 ~ ~-4 minecraft:spawner replace minecraft:crying_obsidian

# スポナー配置
summon minecraft:armor_stand ~4 ~ ~ {Invisible:1b,Invulnerable:1b,Tags:["TypeCheaked","SpawnerCore","SpawnerMarker.A"],Passengers:[]}
summon minecraft:armor_stand ~4 ~ ~4 {Invisible:1b,Invulnerable:1b,Tags:["TypeCheaked","SpawnerCore","SpawnerMarker.A"],Passengers:[]}
summon minecraft:armor_stand ~4 ~ ~-4 {Invisible:1b,Invulnerable:1b,Tags:["TypeCheaked","SpawnerCore","SpawnerMarker.A"],Passengers:[]}
summon minecraft:armor_stand ~-4 ~ ~ {Invisible:1b,Invulnerable:1b,Tags:["TypeCheaked","SpawnerCore","SpawnerMarker.A"],Passengers:[]}
summon minecraft:armor_stand ~-4 ~ ~4 {Invisible:1b,Invulnerable:1b,Tags:["TypeCheaked","SpawnerCore","SpawnerMarker.A"],Passengers:[]}
summon minecraft:armor_stand ~-4 ~ ~-4 {Invisible:1b,Invulnerable:1b,Tags:["TypeCheaked","SpawnerCore","SpawnerMarker.A"],Passengers:[]}
