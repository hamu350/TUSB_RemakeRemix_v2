#> asset:mob/3504/data/2.data_set

# 最終的にPassengersやスポナーの中身に使える形になればそこまでがどのような形でもいい

# dataを初期化
    data remove storage asset: mob

### AssetIdを設定
    data modify storage asset: mob.AssetId set value 3504

### idを設定
    data modify storage asset: mob.id set value "skeleton"

### 体力等nbtを設定
    # 体力
        data modify storage asset: mob.Health set value 100
    # 緩衝体力
        # data modify storage asset: mob.AbsorptionAmount set value 20
    # AIを持っていないか
        # data modify storage asset: mob.NoAI set value true
    # 重力の影響を受けないか
        data modify storage asset: mob.NoGravity set value true
    # 無敵か
        # data modify storage asset: mob.Invulnerable set value true
    # 音を出さないか
        # data modify storage asset: mob.Silent set value true
    # 光るか
        data modify storage asset: mob.Glowing set value true
    # デスポーンしないか
        # data modify storage asset: mob.PersistenceRequired set value true
    # 名前
        data modify storage asset: mob.CustomName set value '{"text":"ヘブンアーチャー"}'

    # 死亡時のルートテーブル
        data modify storage asset: mob.DeathLootTable set value "minecraft:empty"
    # Tags
        # data modify storage asset: mob.Tags set value [example]
    # Motion
        data modify storage asset: mob.Motion set value [0.0,0.2,0.0]
    # Team
        # data modify storage asset: mob.Team set value ""
    # ポータルに入るまでのクールダウン。"CooldownRequired"というtagを付けているとこのnbtが0の時自動で消滅する
        # data modify storage asset: mob.PortalCooldown set value 0
    # 可読性や編集の手間を考慮しなければこれらを全て一つに纏めることも可能です

### Attributes
    # 最大体力
        data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:100}
    # (近接)攻撃力
        # data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:3}
    # 移動速度
        # data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.2}
    # 防具値
        data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:-6}
    # 防具強度
        # data modify storage asset: mob.Attributes append value {Name:generic.armor_toughness, Base:0}
    # ノックバック耐性(0~1)
        # data modify storage asset: mob.Attributes append value {Name:generic.knockback_resistance, Base:0}
    # 索敵範囲
        # data modify storage asset: mob.Attributes append value {Name:generic.follow_range, Base:64}
    # それぞれの詳しい仕様はwikiなどで調べてください
    # 可読性や編集の手間を考慮しなければこれらを全て一つに纏めることも可能です
    # Attribute Modifierというものも使用可能。ただし、UUIDを指定する必要がある(めんどい)
        # data modify storage asset: mob.Attributes[{Name:generic.max_health}] append value {Modifiers:[{Amount:1,Operation:0,UUID:[I;1525,58721857,885,8867183],Name:"example_modifier"}]}
        # Operation:0はn+x+y+z、Operation:1はn×(1+x+y+z)、Operation:2はn×(1+x)×(1+y)×(1+z) Nameは必須ではなさそう
### アイテム
    # init
        data modify storage asset: mob.HandItems set value [{},{}]
        data modify storage asset: mob.ArmorItems set value [{},{},{},{}]
    # 武器
        # メインハンド
            data modify storage asset: mob.HandItems[0] set value {id:"bow",Count:1b,tag:{Enchantments:[{id:"minecraft:power",lvl:6s},{id:"minecraft:flame",lvl:3s}]}} 
        # オフハンド
            data modify storage asset: mob.HandItems[1] set value {id:"tipped_arrow",Count:1b,tag:{CustomPotionEffects:[{Id:15b,Amplifier:0b,Duration:20},{Id:18b,Amplifier:10b,Duration:400}]}}
    # 防具
        # 頭
            data modify storage asset: mob.ArmorItems[3] set value {id:"glowstone",Count:1b}

        # 胴
            data modify storage asset: mob.ArmorItems[2] set value {id:"leather_chestplate",Count:1b,tag:{display:{color:16121702}}}

        # 脚
            data modify storage asset: mob.ArmorItems[1] set value {id:"leather_leggings",Count:1b,tag:{display:{color:16777215}}}
        # 足
            data modify storage asset: mob.ArmorItems[0] set value {id:"leather_boots",Count:1b,tag:{display:{color:16121702}}}

    # 武器、防具のドロップ率を設定します。基本0で [足,脚,胸,頭]、[メインハンド,オフハンド]
        data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]
        data modify storage asset: mob.HandDropChances set value [0.0F,0.0F]
    # data modify storage asset: mob.ActiveEffects append value {Id: 1b, Amplifier: 1b, Duration: -1, ShowIcon: 1b,ShowParticles: 1b}