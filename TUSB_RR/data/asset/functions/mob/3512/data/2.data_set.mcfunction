#> asset:mob/3512/data/2.data_set

# 最終的にPassengersやスポナーの中身に使える形になればそこまでがどのような形でもいい

# dataを初期化
    data remove storage asset: mob

### AssetIdを設定
    data modify storage asset: mob.AssetId set value 3512

### idを設定
    data modify storage asset: mob.id set value "wither_skeleton"

### 体力等nbtを設定
    # 体力
        data modify storage asset: mob.Health set value 350
    # 名前
        data modify storage asset: mob.CustomName set value '{"text":"Armored Robot Mk.1"}'

    # 死亡時のルートテーブル
        data modify storage asset: mob.DeathLootTable set value "minecraft:empty"


### Attributes
    # 最大体力
        data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:1000}
    # (近接)攻撃力
        data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:30}
    # 移動速度
        data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.3}
    # 防具値
        data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:-17}
    # 防具強度
        # data modify storage asset: mob.Attributes append value {Name:generic.armor_toughness, Base:12}
    # ノックバック耐性(0~1)
        data modify storage asset: mob.Attributes append value {Name:generic.knockback_resistance, Base:1.0}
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
            data modify storage asset: mob.HandItems[0] set value {id: "netherite_sword", Count:65b}
        # オフハンド
            data modify storage asset: mob.HandItems[1] set value {id: "netherite_axe", Count:65b}
    # 防具
        # 頭
            data modify storage asset: mob.ArmorItems[3] set value {id: "diamond_block", Count:65b}
        # 胴
            data modify storage asset: mob.ArmorItems[2] set value {id: "netherite_chestplate", Count:65b}
        # 脚
            data modify storage asset: mob.ArmorItems[1] set value {id: "netherite_leggings", Count:65b}
        # 足
            data modify storage asset: mob.ArmorItems[0] set value {id: "netherite_boots", Count:65b}
    # 武器、防具のドロップ率を設定します。基本0で [足,脚,胸,頭]、[メインハンド,オフハンド]
        data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]
        data modify storage asset: mob.HandDropChances set value [0.0F,0.0F]
    data modify storage asset: mob.ActiveEffects append value {Id: 14b, Amplifier: 127b, Duration: -1, ShowParticles: 0b}