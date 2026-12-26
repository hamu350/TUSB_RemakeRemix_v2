#> asset:mob/3515/data/2.data_set

# 最終的にPassengersやスポナーの中身に使える形になればそこまでがどのような形でもいい

# dataを初期化
    data remove storage asset: mob

### AssetIdを設定
    data modify storage asset: mob.AssetId set value 3515

### idを設定
    data modify storage asset: mob.id set value "iron_golem"

### 体力等nbtを設定
    # 体力
        data modify storage asset: mob.Health set value 1000
    # 名前
        data modify storage asset: mob.CustomName set value '{"text":"拠点防衛装置γ"}'

    # 死亡時のルートテーブル
        data modify storage asset: mob.DeathLootTable set value "minecraft:empty"


### Attributes
    # 最大体力
        data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:1000}
    # (近接)攻撃力
        data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:50}
    # 移動速度
        data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.25}
    # 防具値
        # data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:20}
    # 防具強度
        # data modify storage asset: mob.Attributes append value {Name:generic.armor_toughness, Base:12}
    # ノックバック耐性(0~1)
        # data modify storage asset: mob.Attributes append value {Name:generic.knockback_resistance, Base:1}

    # data modify storage asset: mob.ActiveEffects append value {Id: 1b, Amplifier: 1b, Duration: -1, ShowIcon: 1b,ShowParticles: 1b}