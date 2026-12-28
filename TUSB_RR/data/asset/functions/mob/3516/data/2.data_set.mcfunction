#> asset:mob/3516/data/2.data_set

# 最終的にPassengersやスポナーの中身に使える形になればそこまでがどのような形でもいい

# dataを初期化
    data remove storage asset: mob

### AssetIdを設定
    data modify storage asset: mob.AssetId set value 3516

### idを設定
    data modify storage asset: mob.id set value "wither_skeleton"

### 体力等nbtを設定
    # 体力
        data modify storage asset: mob.Health set value 100
    # 名前
        data modify storage asset: mob.CustomName set value '{"text":"Master Chef"}'

    # 死亡時のルートテーブル
        data modify storage asset: mob.DeathLootTable set value "minecraft:empty"


### Attributes
    # 最大体力
        data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:100}
    # (近接)攻撃力
        data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:1}
    # 移動速度
        # data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.2}
    # 防具値
        # data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:20}
    # 防具強度
        # data modify storage asset: mob.Attributes append value {Name:generic.armor_toughness, Base:12}
    # ノックバック耐性(0~1)
        data modify storage asset: mob.Attributes append value {Name:generic.knockback_resistance, Base:1}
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
            data modify storage asset: mob.HandItems[0] set value {id: "iron_sword", Count: 65b, tag: {Enchantments: [{id: "fire_aspect", lvl: 255}], AttributeModifiers: []}}
        # オフハンド
            # data modify storage asset: mob.HandItems[1] set value {}
    # 防具
        # 頭
            data modify storage asset: mob.ArmorItems[3] set value {id: "leather_helmet", Count: 65b, tag: {display: {color: 16777215}}}
        # 胴
            data modify storage asset: mob.ArmorItems[2] set value {id: "leather_chestplate", Count: 65b, tag: {display: {color: 16777215}}}
        # 脚
            data modify storage asset: mob.ArmorItems[1] set value {id: "leather_leggings", Count: 65b, tag: {display: {color: 16777215}}}
        # 足
            data modify storage asset: mob.ArmorItems[0] set value {id: "leather_boots", Count: 65b, tag: {display: {color: 16777215}}}
    # 武器、防具のドロップ率を設定します。基本0で [足,脚,胸,頭]、[メインハンド,オフハンド]
        data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]
        data modify storage asset: mob.HandDropChances set value [0.0F,0.0F]

# 死亡時ポーション
    data modify storage asset: mob.Passengers append value {DeathLootTable:"minecraft:empty",id: "potion", Item: {id: "minecraft:splash_potion", Count: 1b, tag: {CustomPotionColor: 0, CustomPotionEffects: [{Id: 9b, Amplifier: 0b, Duration: 300},{Id: 17b, Amplifier: 126b, Duration:6000}]}}}