#> asset:mob/3001/data/2.data_set
    data remove storage asset: mob

### idを設定
    data modify storage asset: mob.id set value "wither_skeleton"

### 体力等nbtを設定
    # 体力
        data modify storage asset: mob.Health set value 0.01
    # 光るか
        data modify storage asset: mob.Glowing set value true
    # デスポーンするか(trueでしない)
        data modify storage asset: mob.PersistenceRequired set value true
    # 名前
        data modify storage asset: mob.CustomName set value '{"text":"§0§k?§b§k?§0§k?§6§k?§0§k?§c§k?§0§k?§5§k?§0§k?§f§k?§0§k?§4§k?§0§k?"}'
    # 名前を表示するか
        data modify storage asset: mob.CustomNameVisible set value true
    # 死亡時のルートテーブル
        # data modify storage asset: mob.DeathLootTable set value "empty"
    # Tags
        data modify storage asset: mob.Tags set value [SkillMob,InfinityBoss]
    # Team
        data modify storage asset: mob.Team set value Boss

### Attributes
    # 最大体力
        data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:0.01}
    # (近接)攻撃力
        data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:40}
    # 移動速度
        data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.3}
    # 防具値
        data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:-6}
    # 防具強度
        # data modify storage asset: mob.Attributes append value {Name:generic.armor_toughness, Base:12}
    # ノックバック耐性(0~1)
        data modify storage asset: mob.Attributes append value {Name:generic.knockback_resistance, Base:1}
    # 索敵範囲
        data modify storage asset: mob.Attributes append value {Name:generic.follow_range, Base:64}

### アイテム
    # init
        data modify storage asset: mob.HandItems set value [{},{}]
        data modify storage asset: mob.ArmorItems set value [{},{},{},{}]
    # 武器
        # メインハンド
            data modify storage asset: mob.HandItems[0] set value {id:"reinforced_deepslate",Count:1b}
        # オフハンド
            data modify storage asset: mob.HandItems[1] set value {id:"reinforced_deepslate",Count:1b}
    # 防具
        # 頭
            data modify storage asset: mob.ArmorItems[3] set value {id:"crying_obsidian",Count:1b,tag:{Enchantments:[{id:"minecraft:protection",lvl:20}]}}
        # 胴
            data modify storage asset: mob.ArmorItems[2] set value {id:"minecraft:leather_chestplate",Count:1b,tag:{display:{color:1968686}}}
        # 脚
            data modify storage asset: mob.ArmorItems[1] set value {id:"minecraft:leather_leggings",Count:1b,tag:{display:{color:3018831}}}
        # 足
            data modify storage asset: mob.ArmorItems[0] set value {id:"minecraft:leather_boots",Count:1b,tag:{display:{color:5446525}}}
    # 武器、防具のドロップ率を設定します。基本0で [足,脚,胸,頭]、[メインハンド,オフハンド]
        data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]
        data modify storage asset: mob.HandDropChances set value [0.0F,0.0F]
        # 詳しくはwiki見てね！
    data modify storage asset: mob.ActiveEffects append value {Id:14,Amplifier:127,Duration:2147483647,ShowParticles:0b}

# AEC
    data modify storage asset: mob.Passengers set value [{id:"minecraft:area_effect_cloud",Particle:"dripping_obsidian_tear",Radius:0.1f,Duration:28,Effects:[{Id:11,Amplifier:3b,Duration:10,ShowParticles:0b}]}]
    data modify storage asset: mob.Passengers append value {id:"minecraft:area_effect_cloud",Particle:"dripping_obsidian_tear",Tags:[RidingRequired,TypeChecked],Radius:0.1f,Duration:32767,ReapplicationDelay:60,Effects:[{Id:1,Amplifier:19b,Duration:3,ShowParticles:0b},{Id:25,Amplifier:49b,Duration:2,ShowParticles:0b}]}
    data modify storage asset: mob.custom_spawn_rules set value {sky_light_limit:{min_inclusive:0,max_inclusive:15},block_light_limit:{min_inclusive:0,max_inclusive:15}}