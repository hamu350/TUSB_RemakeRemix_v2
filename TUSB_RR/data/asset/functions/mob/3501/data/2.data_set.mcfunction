#> asset:mob/3501/data/2.data_set

# 最終的にPassengersやスポナーの中身に使える形になればそこまでがどのような形でもいい

# dataを初期化
    data remove storage asset: mob

### AssetIdを設定
    data modify storage asset: mob.AssetId set value 3501

### idを設定
    data modify storage asset: mob.id set value "zombified_piglin"

### 体力等nbtを設定
    # 体力
        data modify storage asset: mob.Health set value 650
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
        data modify storage asset: mob.CustomName set value '{"text":"エンジェルシールダー"}'

    # 死亡時のルートテーブル
        data modify storage asset: mob.DeathLootTable set value "minecraft:empty"
    # Tags
        # data modify storage asset: mob.Tags set value [SkillMob,WarpOnly]
    # Team
        # data modify storage asset: mob.Team set value ""
    # ポータルに入るまでのクールダウン。"CooldownRequired"というtagを付けているとこのnbtが0の時自動で消滅する
        # data modify storage asset: mob.PortalCooldown set value 0
    # 可読性や編集の手間を考慮しなければこれらを全て一つに纏めることも可能です

### Attributes
    # 最大体力
        data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:650}
    # (近接)攻撃力
        data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:3}
    # 移動速度
        data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.3}
    # 防具値
        data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:-6}
### アイテム
    # init
        data modify storage asset: mob.HandItems set value [{},{}]
        data modify storage asset: mob.ArmorItems set value [{},{},{},{}]
    # 武器
        # メインハンド
            data modify storage asset: mob.HandItems[0] set value {id:"shield",Count:1b}
        # オフハンド
            data modify storage asset: mob.HandItems[1] set value {id:"totem_of_undying",Count:3b}
    # 防具
        # 頭
            data modify storage asset: mob.ArmorItems[3] set value {id:"quartz_block",Count:1b}
        # 胴
            data modify storage asset: mob.ArmorItems[2] set value {id:"leather_chestplate",Count:1b,tag:{display:{color:16777215}}}
        # 脚
            data modify storage asset: mob.ArmorItems[1] set value {id:"leather_leggings",Count:1b,tag:{display:{color:16777215}}}
        # 足
            data modify storage asset: mob.ArmorItems[0] set value {id:"leather_boots",Count:1b,tag:{display:{color:16777215}}}
    # 武器、防具のドロップ率を設定します。基本0で [足,脚,胸,頭]、[メインハンド,オフハンド]
        data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]
        data modify storage asset: mob.HandDropChances set value [0.0F,0.0F]
    data modify storage asset: mob.ActiveEffects append value {Id: 8b, Amplifier: 4b, Duration: -1, ShowParticles: 0b}
    data modify storage asset: mob.ActiveEffects append value {Id: 28b, Amplifier: 0b, Duration: -1, ShowParticles: 0b}

# 演出用AEC、
    data modify storage asset: mob.Passengers set value [{DeathLootTable:"minecraft:empty",id:"area_effect_cloud",Duration:100,Particle:"end_rod",Radius:0.1},{DeathLootTable:"minecraft:empty",id:"potion",Item:{id:"minecraft:splash_potion",Count:1b,tag:{CustomPotionEffects:[{Id:7b,Amplifier:1b,Duration:1},{Id:17b,Amplifier:0b,Duration:100}]}}}]