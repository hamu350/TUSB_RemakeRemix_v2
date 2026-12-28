#> asset:mob/3505/data/2.data_set

# 最終的にPassengersやスポナーの中身に使える形になればそこまでがどのような形でもいい

# dataを初期化
data remove storage asset: mob

data modify storage asset: mob set value {AssetId:3505}

### idを設定
data modify storage asset: mob.id set value "witch"

### 体力等nbtを設定
# 体力
 data modify storage asset: mob.Health set value 300
# 音を出すか
 data modify storage asset: mob.Silent set value true
# 名前
 data modify storage asset: mob.CustomName set value '{"text":"ヘブンメイジ"}'
# 名前を表示するか
# data modify storage asset: mob.CustomNameVisible set value true
# 死亡時のルートテーブル
 data modify storage asset: mob.DeathLootTable set value "minecraft:empty"

### Attributes
# 最大体力
 data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:300}
### ArmorItems
    # init
         data modify storage asset: mob.HandItems set value [{},{}]
         data modify storage asset: mob.ArmorItems set value [{},{},{},{}]
 # 防具
        # 頭
            data modify storage asset: mob.ArmorItems[3] set value {id:"quartz_block",Count:1b}
# 防具のドロップ率を設定します。基本0で [足,脚,胸,頭]
 data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]

data modify storage asset: mob.Passengers set value [{DeathLootTable:"minecraft:empty",id:"minecraft:spawner_minecart",SpawnCount:1,SpawnRange:4,Delay:-1,MinSpawnDelay:100,MaxSpawnDelay:150,RequiredPlayerRange:16,SpawnPotentials:[{weight:1,data:{entity:{DeathLootTable:"minecraft:empty",id:"minecraft:villager",DeathTime:19,Tags:["Garbage"],Passengers:[{DeathLootTable:"minecraft:empty",id:"minecraft:arrow",pickup:0b,Passengers:[{DeathLootTable:"minecraft:empty",id:"minecraft:area_effect_cloud",Particle:"item_snowball",Radius:3f,Duration:10,Tags:["RidingRequired"],Effects:[{Id:2b,Amplifier:5b,Duration:10}]}]}]}}},{weight:1,data:{entity:{DeathLootTable:"minecraft:empty",id:"minecraft:villager",DeathTime:19,Tags:["Garbage"],Passengers:[{DeathLootTable:"minecraft:empty",id:"minecraft:arrow",pickup:0b,Passengers:[{DeathLootTable:"minecraft:empty",id:"minecraft:area_effect_cloud",Particle:"soul_fire_flame",Radius:3f,Duration:10,Tags:["RidingRequired"],Effects:[{Id:17b,Amplifier:0b,Duration:40},{Id:25b,Amplifier:3b,Duration:40}]}]}]}}},{weight:1,data:{entity:{DeathLootTable:"minecraft:empty",id:"minecraft:villager",DeathTime:19,Tags:["Garbage"],Passengers:[{DeathLootTable:"minecraft:empty",id:"minecraft:endermite",Silent:1b,PortalCooldown:160,Health:100f,Tags:["CooldownRequired"],Passengers:[{DeathLootTable:"minecraft:empty",id:"minecraft:area_effect_cloud",Particle:"witch",Radius:1f,Duration:32767,Tags:["RidingRequired"],Effects:[{Id:7b,Amplifier:1b,Duration:2}]}],ActiveEffects:[{Id:14b,Amplifier:126b,Duration:2147483647}],Attributes:[{Name:generic.max_health,Base:100},{Name:generic.attack_damage,Base:0}]}]}}},{weight:1,data:{entity:{DeathLootTable:"minecraft:empty",id:"minecraft:villager",DeathTime:19,Tags:["Garbage"],Passengers:[{DeathLootTable:"minecraft:empty",id:"minecraft:endermite",Silent:1b,PortalCooldown:160,Health:100f,Tags:["CooldownRequired"],Passengers:[{DeathLootTable:"minecraft:empty",id:"minecraft:potion",Tags:["RidingRequired"],Passengers:[{DeathLootTable:"minecraft:empty",id:"minecraft:area_effect_cloud",Particle:"explosion",Radius:1f,Duration:32767,Tags:["RidingRequired"],Effects:[{Id:25b,Amplifier:49b,Duration:2}]}],Item:{id:"minecraft:quartz_block",Count:65b}}],ActiveEffects:[{Id:14b,Amplifier:126b,Duration:2147483647}],Attributes:[{Name:generic.max_health,Base:100},{Name:generic.attack_damage,Base:0}]}]}}}]}]