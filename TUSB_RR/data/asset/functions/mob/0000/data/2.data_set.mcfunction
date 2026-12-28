#> asset:mob/0000.example/data/2.data_set

# init
    data remove storage asset: mob

### ID
    data modify storage asset: mob.id set value "skeleton"

### NBT
    # 体力 ( 0 ~ 1024 )
        data modify storage asset: mob.Health set value 20
    # 緩衝体力 ( 0 ~ 3.4028235E38f )
        data modify storage asset: mob.AbsorptionAmount set value 20
    # NoAI
        data modify storage asset: mob.NoAI set value true
    # 無敵
        data modify storage asset: mob.Invulnerable set value false
    # 消音の有無
        data modify storage asset: mob.Silent set value true
    # 発光の有無
        data modify storage asset: mob.Glowing set value true
    # デスポーンの無効化
        data modify storage asset: mob.PersistenceRequired set value false
    # 名前
        data modify storage asset: mob.CustomName set value '{"text":"Example"}'
    # 名前の常時表示
        data modify storage asset: mob.CustomNameVisible set value true
    # ルートテーブル
        data modify storage asset: mob.DeathLootTable set value "minecraft:empty"
    # Tags
        data modify storage asset: mob.Tags set value ["example","CooldownRequired"]
    # PortalCooldown
        data modify storage asset: mob.PortalCooldown set value 1000

### Attributes
    # 最大体力 ( 0 ~ 1024 )
        data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:100}
    # 攻撃力 ( 0 ~ 1024 )
        data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:10}
    # 移動速度
        data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.2}
    # 防具値 ( 0 ~ 30 )
        data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:20}
    # 防具強度 ( 0 ~ 10 )
        data modify storage asset: mob.Attributes append value {Name:generic.armor_toughness, Base:12}
    # ノックバック耐性 ( 0 ~ 1 )
        data modify storage asset: mob.Attributes append value {Name:generic.knockback_resistance, Base:1}
    # 索敵範囲
        data modify storage asset: mob.Attributes append value {Name:generic.follow_range, Base:64}
    # 攻撃のノックバック ( 0 ~ 5 )
        data modify storage asset: mob.Attributes append value {Name:generic.attack_knockback, Base:1}
    # Attribute Modifier
        data modify storage asset: mob.Attributes[{Name:generic.max_health}] append value {Modifiers:[{Amount:1,Operation:0,UUID:[I;350,350,350,350],Name:"example_modifier"}]}

### Items
    # 防具立てを経由し、アイテムを持たせる
        summon minecraft:armor_stand -1900.0 10.0 -100.0 {Tags:["ItemHolder"]}
    # /loot or /item で装備
        loot replace entity @e[tag=ItemHolder,limit=1] armor.head loot asset:rr_item/other/mary
        item replace entity @e[tag=ItemHolder,limit=1] armor.chest with diamond_chestplate{Unbreakable:true} 1
        item replace entity @e[tag=ItemHolder,limit=1] armor.legs with diamond_leggings{Unbreakable:true} 1
        item replace entity @e[tag=ItemHolder,limit=1] armor.feet with diamond_boots{Unbreakable:true} 1
        loot replace entity @e[tag=ItemHolder,limit=1] weapon.mainhand loot asset:rr_item/bow/barret_m82
        item replace entity @e[tag=ItemHolder,limit=1] weapon.offhand with shield{Damage:256} 1
    # 終了処理
        data modify storage asset: mob.ArmorItems set from entity @e[tag=ItemHolder,limit=1] ArmorItems
        data modify storage asset: mob.HandItems set from entity @e[tag=ItemHolder,limit=1] HandItems
    kill @e[tag=ItemHolder,limit=1]
    # 防具・手持ちのドロップ率
        data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]
        data modify storage asset: mob.HandDropChances set value [0.0F,0.0F]

### ActiveEffects
    # 直接nbtを指定して追加
        data modify storage asset: mob.ActiveEffects append value {Id:0,Amplifier:1,Duration:600,ShowParticles:0b}
        data modify storage asset: mob.ActiveEffects append value {Id:1,Amplifier:4,Duration:600,ShowParticles:0b}

### Passengers
    # storage _: _ で行う
        data modify storage _: _ set from storage asset: mob
    # #asset:mob/get_data からデータを取り出す場合
        data modify storage asset:context id set value 1
        function #asset:mob/get_data
        data modify storage _: _.Passengers append from storage asset: mob
        data remove storage asset: mob
    # 直接nbtを指定する場合
        data modify storage asset: mob.id set value "area_effect_cloud"
        data modify storage asset: mob set value {DeathLootTable:"minecraft:empty",Duration:32767,WatiTime:0,Particle:"end_rod"}
        data modify storage asset: mob.Effects set value [{Id:1,Amplifier:1,Duration:1}]
        data modify storage _: _.Passengers append from storage asset: mob
    # 終了処理
        data modify storage asset: mob set from storage _: _
        data remove storage _: _

### Spawner nbt
    data modify storage asset: mob.custom_spawn_rules set value {sky_light_limit:{min_inclusive:0,max_inclusive:15},block_light_limit:{min_inclusive:0,max_inclusive:15}}

# effect一覧
    #{Name:speed,id:1} 移動速度上昇 +(lv*20)%
    #{Name:slowness,id:2} 移動速度低下 -(lv*15)%
    #{Name:haste,id:3} 採掘速度上昇 +(lv*20)%
    #{Name:mining_fatigue,id:4} 採掘速度低下 1*(0.3^lv)
    #{Name:strength,id:5} 攻撃力上昇 +(lv*3)
    #{Name:instant_health,id:6} 即時回復 (2^lv)*2
    #{Name:instant_damage,id:7} 即時ダメージ (2^lv)*3
    #{Name:jump_boost,id:8} 跳躍力上昇 1.25*(1+lv*0.5)
    #{Name:nausea,id:9} 吐き気
    #{Name:regeneration,id:10} 再生
    #{Name:resistance,id:11} 耐性 100-lv*20%
    #{Name:fire_resistance,id:12} 火炎耐性
    #{Name:water_breathing,id:13} 水中呼吸
    #{Name:invisibility,id:14} 透明化 tusb_remake:player/invisible
    #{Name:blindness,id:15} 盲目
    #{Name:night_vision,id:16} 暗視
    #{Name:hunger,id:17} 空腹
    #{Name:weakness,id:18} 弱体化 -(lv*4)
    #{Name:poison,id:19} 毒
    #{Name:wither,id:20} ウィザー
    #{Name:health_boots,id:21} 体力増強 +(lv*4)
    #{Name:absorption,id:22} 緩衝体力増加 +(lv*4)
    #{Name:saturation,id:23} 満腹度回復 +(lv*1)
    #{Name:glowing,id:24} 発光
    #{Name:levitation,id:25} 浮遊
    #{Name:luck,id:26} 運
    #{Name:bad_luck,id:27} 不運
    #{Name:slow_falling,id:28} 低速落下
    #{Name:conduit_power,id:29} コンジットパワー
    #{Name:dolphins_grace,id:30} イルカの好意
    #{Name:bad_omen,id:31} 不吉な予感
    #{Name:hero_of_the_village,id:32} 村の英雄
    #{Name:darkness,id:33} 暗闇
