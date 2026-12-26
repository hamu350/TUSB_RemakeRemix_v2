#> asset:mob/3503/data/2.data_set

# 最終的にPassengersやスポナーの中身に使える形になればそこまでがどのような形でもいい

# dataを初期化
    data remove storage asset: mob

### AssetIdを設定
    data modify storage asset: mob.AssetId set value 3503

### idを設定
    data modify storage asset: mob.id set value "skeleton"

### 体力等nbtを設定
    # 体力
        data modify storage asset: mob.Health set value 200
    # 名前
        data modify storage asset: mob.CustomName set value '{"text":"エンジェルサモナー"}'

    # 死亡時のルートテーブル
        data modify storage asset: mob.DeathLootTable set value "minecraft:empty"
    # Tags
        # data modify storage asset: mob.Tags set value [example]
    # Motion
        data modify storage asset: mob.Motion set value [0.0,0.1,0.0]
    # Team
        # data modify storage asset: mob.Team set value ""
    # ポータルに入るまでのクールダウン。"CooldownRequired"というtagを付けているとこのnbtが0の時自動で消滅する
        # data modify storage asset: mob.PortalCooldown set value 0
    # 可読性や編集の手間を考慮しなければこれらを全て一つに纏めることも可能です

### Attributes
    # 最大体力
        data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:200}
    # (近接)攻撃力
        data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:10}
    # 移動速度
        data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.1}
    # 防具値
        # data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:20}
### アイテム
    # init
        data modify storage asset: mob.HandItems set value [{},{}]
        data modify storage asset: mob.ArmorItems set value [{},{},{},{}]
    # 武器
        # メインハンド
            data modify storage asset: mob.HandItems[0] set value {id:"carrot_on_a_stick",Count:1b}
        # オフハンド
            data modify storage asset: mob.HandItems[1] set value {id:"spawner",Count:1b}
    # 防具
        # 頭
            data modify storage asset: mob.ArmorItems[3] set value {}
        # 胴
            data modify storage asset: mob.ArmorItems[2] set value {id:"leather_chestplate",Count:1b,tag:{display:{color:16777215}}}
        # 脚
            data modify storage asset: mob.ArmorItems[1] set value {id:"leather_leggings",Count:1b,tag:{display:{color:16777215}}}
        # 足
            data modify storage asset: mob.ArmorItems[0] set value {id:"leather_boots",Count:1b,tag:{display:{color:16777215}}}
    # 武器、防具のドロップ率を設定します。基本0で [足,脚,胸,頭]、[メインハンド,オフハンド]
        data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]
        data modify storage asset: mob.HandDropChances set value [0.0F,0.0F]

# 子Mobを順に組み立てる間、親のデータを退避する。
data modify storage asset: angel_summoner set from storage asset: mob
data modify storage asset: angel_summoner.Passengers set value [{DeathLootTable:"minecraft:empty",id:"minecraft:spawner_minecart",SpawnCount:1,SpawnRange:16,RequiredPlayerRange:32,MaxNearbyEntities:99,Delay:-1,MinSpawnDelay:800,MaxSpawnDelay:1600,Invulnerable:1b},{DeathLootTable:"minecraft:empty",id:"minecraft:spawner_minecart",SpawnCount:1,SpawnRange:4,RequiredPlayerRange:16,MaxNearbyEntities:99,Delay:-1,MinSpawnDelay:200,MaxSpawnDelay:800,Invulnerable:1b}]

# 参照元の形式に合わせ、死亡直前の村人の乗客として子Mobを出現させる。
function asset:mob/3502/data/2.data_set
data modify storage asset: angel_summoner.Passengers[0].SpawnPotentials append value {weight:1,data:{entity:{DeathLootTable:"minecraft:empty",id:"minecraft:villager",Health:0.0f,DeathTime:19s}}}
data modify storage asset: angel_summoner.Passengers[0].SpawnPotentials[-1].data.entity.Passengers append from storage asset: mob

function asset:mob/3504/data/2.data_set
data modify storage asset: angel_summoner.Passengers[1].SpawnPotentials append value {weight:4,data:{entity:{DeathLootTable:"minecraft:empty",id:"minecraft:villager",Health:0.0f,DeathTime:19s}}}
data modify storage asset: angel_summoner.Passengers[1].SpawnPotentials[-1].data.entity.Passengers append from storage asset: mob

function asset:mob/3505/data/2.data_set
data modify storage asset: angel_summoner.Passengers[1].SpawnPotentials append value {weight:3,data:{entity:{DeathLootTable:"minecraft:empty",id:"minecraft:villager",Health:0.0f,DeathTime:19s}}}
data modify storage asset: angel_summoner.Passengers[1].SpawnPotentials[-1].data.entity.Passengers append from storage asset: mob

function asset:mob/3506/data/2.data_set
data modify storage asset: angel_summoner.Passengers[1].SpawnPotentials append value {weight:2,data:{entity:{DeathLootTable:"minecraft:empty",id:"minecraft:villager",Health:0.0f,DeathTime:19s}}}
data modify storage asset: angel_summoner.Passengers[1].SpawnPotentials[-1].data.entity.Passengers append from storage asset: mob

function asset:mob/3501/data/2.data_set
data modify storage asset: angel_summoner.Passengers[1].SpawnPotentials append value {weight:1,data:{entity:{DeathLootTable:"minecraft:empty",id:"minecraft:villager",Health:0.0f,DeathTime:19s}}}
data modify storage asset: angel_summoner.Passengers[1].SpawnPotentials[-1].data.entity.Passengers append from storage asset: mob

data modify storage asset: mob set from storage asset: angel_summoner
data remove storage asset: angel_summoner