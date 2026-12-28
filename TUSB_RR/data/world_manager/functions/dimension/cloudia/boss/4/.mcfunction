#> world_manager:dimension/cloudia/boss/4/
#
# 
#
# @within function world_manager:dimension/cloudia/boss/schedule

# スポナーブロックに置き換え
fill ~1 ~3 ~3 ~-1 ~3 ~-1 minecraft:spawner replace minecraft:crying_obsidian

# スポナー配置 リーンカーネイト
summon minecraft:armor_stand ~ ~2.5 ~ {NoBasePlate:true,Marker:true,Small:true,Invisible:1b,Invulnerable:1b,Tags:["TypeCheaked","SpawnerCore","Spawner","SpawnerMarker.A"],Passengers:[{id:"minecraft:spawner_minecart",Motion: [0.0d, 0.0d, 0.0d], MaxNearbyEntities: 6s, RequiredPlayerRange: 16s, CustomDisplayTile: 1b, SpawnCount: 1s, DisplayState: {Properties: {east: "false", south: "false", north: "false", west: "false", up: "false", down: "false"}, Name: "minecraft:chorus_plant"}, Invulnerable: 1b, SpawnData: {entity: {}}, Air: 300s, OnGround: 1b, MaxSpawnDelay: 400s, PortalCooldown: 0, Rotation: [0.0f, 0.0f], Delay: 1s, FallDistance: 0.0f, DisplayOffset: 12, Fire: -1s, SpawnRange: 4s, Tags: ["TypeChecked", "SystemEntity", "SpawnerCore", "Spawner"], MinSpawnDelay: 100s, SpawnPotentials: [{weight:1,data:{entity:{}}}]}]}

# 王を直でsummon

# 演出
title @a[distance=..64] times 10 50 10
title @a[distance=..64] subtitle {"translate": "§5§l--- §r§4§l終焉ヲ告ゲル者 §r§5§l---"}
title @a[distance=..64] title {"translate": "§4§k|§c§k|§4§k|§d§k|§4§k|§r §5§l深淵ノ王 §4§k|§d§k|§4§k|§c§k|§4§k|§r"}

# loop開始
schedule function world_manager:dimension/cloudia/boss/4/schedule 1s
