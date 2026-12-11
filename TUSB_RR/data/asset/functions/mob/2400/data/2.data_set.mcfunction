#> asset:mob/0000/data/2.data_set

# dataを初期化
data remove storage asset: mob

# キャリアーガストのデータを突っ込む
data modify storage asset: mob set value {Passengers: [{Life: 10, id: "minecraft:firework_rocket", Passengers: [{Passengers: [{Passengers: [{Passengers: [{RequiredPlayerRange: 32s, MaxNearbyEntities: 3s, CustomDisplayTile: 1b, SpawnCount: 1s, DisplayState: {Name: "minecraft:enchanting_table"}, DisplayTile: "minecraft:enchanting_table", Invulnerable: 1b, SpawnData: {}, MaxSpawnDelay: 120s, Delay: -1s, DisplayOffset: 8, CustomName: '{"text":"スティーブキャリアー"}', DeathLootTable: "empty", id: "minecraft:spawner_minecart", SpawnRange: 6s, MinSpawnDelay: 40s}, {Particle: "end_rod", Radius: 0.05f, ReapplicationDelay: 0, CustomName: '{"text":"キャリアーオーラ"}', RadiusOnUse: 0.0f, Duration: 80, id: "minecraft:area_effect_cloud", Effects: []}], CustomName: '{"text":"ガストキャリアー"}', Health: 1000.0f, Attributes: [{Base: 1000.0d, Name: "generic.max_health"}, {Base: 1.0d, Name: "generic.knockback_resistance"}, {Base: 0.0d, Name: "generic.follow_range"}], Silent: 1b, id: "minecraft:ghast", ExplosionPower: 0}], CustomName: '{"text":"ﾅﾋﾞｹﾞｰﾄ"}', Team:"NoCollision", NoGravity:true, Size: 5, Attributes: [{Base:400.0d, Name: "generic.max_health"} ,{Base: 0.5d, Name: "generic.knockback_resistance"}, {Base: 80.0d, Name: "generic.follow_range"}], Silent: 1b, DeathLootTable: "empty", id: "minecraft:magma_cube", Health:400.0f, AbsorptionAmount: 100.0f, ActiveEffects: [{Amplifier: 127b, Duration: 2147483647, Id: 14b}, {Amplifier: 0b, Duration: 2147483647, Id: 20b}]}], CustomName: '{"text":"ﾗﾝﾀﾞﾑﾑｰﾊﾞｰ"}', Health: 5.0f, Attributes: [{Base: 5.0d, Name: "generic.max_health"}], Silent: 1b, id: "minecraft:bat", ActiveEffects: [{Amplifier: 127b, Duration: 2147483647, Id: 14b}, {Amplifier: 127b, Duration: 2147483647, Id: 20b}]}], CustomName: '{"text":"不発弾"}', LifeTime: 30}], Health: 0.0f, DeathTime: 19s, Xp: 0, Silent: 1b, VillagerData: {profession: "minecraft:farmer", type: "minecraft:plains", level: 1}, id: "minecraft:villager"}

# Delayとかを設定する
data modify storage asset: mob.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0] merge value {RequiredPlayerRange:64,Delay:-1, MinSpawnDelay:20, MaxSpawnDelay:60,CustomName:'{"text":"カースキャリアー"}'}

# スポナーにカースを詰め込む
data modify storage _: _ set from storage asset: mob
function asset:mob//data/2.data_set
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials append value {data:{entity:{}},weight:1}
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials[-1].data.entity set from storage asset: mob
function asset:mob//data/2.data_set
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials append value {data:{entity:{}},weight:1}
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials[-1].data.entity set from storage asset: mob
function asset:mob//data/2.data_set
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials append value {data:{entity:{}},weight:1}
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials[-1].data.entity set from storage asset: mob
function asset:mob//data/2.data_set
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials append value {data:{entity:{}},weight:1}
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials[-1].data.entity set from storage asset: mob
function asset:mob//data/2.data_set
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials append value {data:{entity:{}},weight:1}
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials[-1].data.entity set from storage asset: mob
function asset:mob//data/2.data_set
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials append value {data:{entity:{}},weight:1}
data modify storage _: _.Passengers[0].Passengers[0].Passengers[0].Passengers[0].Passengers[0].SpawnPotentials[-1].data.entity set from storage asset: mob
data modify storage asset: mob set from storage _: _
data remove storage _: _
