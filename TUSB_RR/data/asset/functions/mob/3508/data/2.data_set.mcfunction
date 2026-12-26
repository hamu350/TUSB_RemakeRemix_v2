#> asset:mob/3508/data/2.data_set

# 最終的にPassengersやスポナーの中身に使える形になればそこまでがどのような形でもいい

# dataを初期化
    data remove storage asset: mob

### AssetIdを設定
    data modify storage asset: mob.AssetId set value 3508

### idを設定
    data modify storage asset: mob.id set value "vex"
    data modify storage asset: mob.DeathLootTable set value "minecraft:empty"

### 体力等nbtを設定
    # 体力
        data modify storage asset: mob.Health set value 50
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
        data modify storage asset: mob.CustomName set value '{"text":"スターアウター"}'

    # 死亡時のルートテーブル
        # data modify storage asset: mob.DeathLootTable set value "empty"
    # Tags
        data modify storage asset: mob.Tags set value ["RiderRequired"]
    # Team
        # data modify storage asset: mob.Team set value ""
    # ポータルに入るまでのクールダウン。"CooldownRequired"というtagを付けているとこのnbtが0の時自動で消滅する
        # data modify storage asset: mob.PortalCooldown set value 0
    # 可読性や編集の手間を考慮しなければこれらを全て一つに纏めることも可能です

### Attributes
    # 最大体力
        data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:50}
    # (近接)攻撃力
        data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:10}
    # 移動速度
        # data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.2}
    # 防具値
        # data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:20}
    # 防具強度
        # data modify storage asset: mob.Attributes append value {Name:generic.armor_toughness, Base:12}
    # ノックバック耐性(0~1)
        # data modify storage asset: mob.Attributes append value {Name:generic.knockback_resistance, Base:1}
    # 索敵範囲
        data modify storage asset: mob.Attributes append value {Name:generic.follow_range, Base:64}
    # それぞれの詳しい仕様はwikiなどで調べてください
    # 可読性や編集の手間を考慮しなければこれらを全て一つに纏めることも可能です
    # Attribute Modifierというものも使用可能。ただし、UUIDを指定する必要がある(めんどい)
        # data modify storage asset: mob.Attributes[{Name:generic.max_health}] append value {Modifiers:[{Amount:1,Operation:0,UUID:[I;1525,58721857,885,8867183],Name:"example_modifier"}]}
        # Operation:0はn+x+y+z、Operation:1はn×(1+x+y+z)、Operation:2はn×(1+x)×(1+y)×(1+z) Nameは必須ではなさそう
### アイテム
    # init
        # data modify storage asset: mob.HandItems set value [{},{}]
        # data modify storage asset: mob.ArmorItems set value [{},{},{},{}]
    # 武器
        # メインハンド
            # data modify storage asset: mob.HandItems[0] set value 
        # オフハンド
            # data modify storage asset: mob.HandItems[1] set value 
    # 防具
        # 頭
            # data modify storage asset: mob.ArmorItems[3] set value 
        # 胴
            # data modify storage asset: mob.ArmorItems[2] set value 
        # 脚
            # data modify storage asset: mob.ArmorItems[1] set value 
        # 足
            # data modify storage asset: mob.ArmorItems[0] set value 
    # 武器、防具のドロップ率を設定します。基本0で [足,脚,胸,頭]、[メインハンド,オフハンド]
        # data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]
        # data modify storage asset: mob.HandDropChances set value [0.0F,0.0F]
    data modify storage asset: mob.ActiveEffects append value {Id: 14b, Amplifier: 127b, Duration: -1, ShowParticles: 0b}

# guardian
    # 追加
        data modify storage asset: mob.Passengers append value {DeathLootTable:"minecraft:empty",id: "guardian"}
    # nbt
        # Health
            data modify storage asset: mob.Passengers[0].Health set value 200
        # name
            data modify storage asset: mob.Passengers[0].CustomName set value '{"text":"スターアウター"}'
        # tag
            data modify storage asset: mob.Passengers[0].Tags set value ["RidingRequired"]
        # Silent
            data modify storage asset: mob.Passengers[0].Silent set value true
        # loot_table
            data modify storage asset: mob.Passengers[0].DeathLootTable set value "minecraft:empty"
        # invisibility
            data modify storage asset: mob.Passengers[0].ActiveEffects append value {Id: 14b, Amplifier: 127b, Duration: -1, ShowParticles: 0b}
    # Attributes
        # 最大体力
            data modify storage asset: mob.Passengers[0].Attributes append value {Name:generic.max_health, Base:200}
        # (近接)攻撃力
            data modify storage asset: mob.Passengers[0].Attributes append value {Name:generic.attack_damage, Base:20}

# AEC
    # Star Aura1をガーディアンより前に乗せる
        data modify storage asset: mob.Passengers prepend value {DeathLootTable:"minecraft:empty",id: "minecraft:area_effect_cloud",Radius: 0.1f,Duration: 32767,Particle:"dust 0.5 0.5 0 1"}
    # Star Aura2
        data modify storage asset: mob.Passengers append value {DeathLootTable:"minecraft:empty",id: "minecraft:area_effect_cloud",Radius: 0.1f,Duration: 32767,Particle:"dust 0 0.5 0.5 1"}
    # Star Aura3
        data modify storage asset: mob.Passengers append value {DeathLootTable:"minecraft:empty",id: "minecraft:area_effect_cloud",Radius: 0.1f,Duration: 32767,Particle:"dust 0.5 0 0.5 1"}