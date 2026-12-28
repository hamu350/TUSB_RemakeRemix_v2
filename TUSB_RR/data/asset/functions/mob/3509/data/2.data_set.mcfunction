#> asset:mob/3509/data/2.data_set

# 最終的にPassengersやスポナーの中身に使える形になればそこまでがどのような形でもいい

# dataを初期化
    data remove storage asset: mob

### AssetIdを設定
    data modify storage asset: mob.AssetId set value 3509

### idを設定
    data modify storage asset: mob.id set value "endermite"
    data modify storage asset: mob.DeathLootTable set value "minecraft:empty"

### 体力等nbtを設定
    # 体力
        data modify storage asset: mob.Health set value 500
    # 緩衝体力
        # data modify storage asset: mob.AbsorptionAmount set value 20
    # AIを持っていないか
        # data modify storage asset: mob.NoAI set value true
    # 重力の影響を受けないか
        # data modify storage asset: mob.NoGravity set value true
    # 無敵か
        # data modify storage asset: mob.Invulnerable set value true
    # 音を出さないか
        data modify storage asset: mob.Silent set value true
    # 光るか
        # data modify storage asset: mob.Glowing set value true
    # デスポーンしないか
        # data modify storage asset: mob.PersistenceRequired set value true
    # 名前
        data modify storage asset: mob.CustomName set value '{"text":"スターバグ"}'

    # 死亡時のルートテーブル
        # data modify storage asset: mob.DeathLootTable set value "empty"


### Attributes
    # 最大体力
        data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:500}
    # (近接)攻撃力
        data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:-1}
    # 移動速度
        data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.15}
    # 防具値
        # data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:0}
    # 防具強度
        # data modify storage asset: mob.Attributes append value {Name:generic.armor_toughness, Base:12}
    # ノックバック耐性(0~1)
        data modify storage asset: mob.Attributes append value {Name:generic.knockback_resistance, Base:1.0}


# Passengers
    # 騎乗位置をずらす
        data modify storage asset: mob.Passengers append value {DeathLootTable:"minecraft:empty",id:"minecraft:item",Age:-32768,PickupDelay:32767,Tags:["RidingRequired"],Item:{id:"minecraft:ender_pearl",Count:1b}}
    # スターバグオーラ
        data modify storage asset: mob.Passengers[0].Passengers append value {DeathLootTable:"minecraft:empty",id: "minecraft:area_effect_cloud",Radius: 1.5f,ReapplicationDelay: 1,Duration: 32767,Particle: "dust 0.25 0 0.5 1",Tags: ["RidingRequired"],Effects: [{Id: 2b,Amplifier: 9b,Duration: 20},{Id: 18b,Amplifier: 9b,Duration: 20},{Id: 15b,Amplifier: 0b,Duration: 20},{Id: 17b,Amplifier: 126b,Duration: 20},{Id: 7b,Amplifier: 1b,Duration: 1}]}