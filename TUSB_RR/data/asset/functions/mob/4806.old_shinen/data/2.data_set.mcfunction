#> asset:mob/4806.old_shinen/data/2.data_set

data remove storage asset: mob

# この下のコメント郡は無視！mobを編集する時には使うよ

### idを設定
data modify storage asset: mob.id set value "minecraft:zombie"

### 体力等nbtを設定
# 体力
data modify storage asset: mob.Health set value 1020
# 緩衝体力
# data modify storage asset: mob.AbsorptionAmount set value 20
# AIを持っているか
# data modify storage asset: mob.NoAI set value true
# 無敵か
# data modify storage asset: mob.Invulnerable set value true
# 音を出すか
# data modify storage asset: mob.Silent set value true
# 光るか
# data modify storage asset: mob.Glowing set value true
# デスポーンするか
data modify storage asset: mob.PersistenceRequired set value true
# 名前
data modify storage asset: mob.CustomName set value '{"text":"古の深淵様"}'
# 名前を表示するか
# data modify storage asset: mob.CustomNameVisible set value true
# 死亡時のルートテーブル
data modify storage asset: mob.DeathLootTable set value "empty"
# Tags
data modify storage asset: mob.Tags set value ["akuu","AbyssWarp"]
# ポータルに入るまでのクールダウン。"CooldownRequired"というtagを付けているとこのnbtが0の時自動で消滅する
# data modify storage asset: mob.PortalCooldown set value 0
# 可読性や編集の手間を考慮しなければこれらを全て一つに纏めることも可能です

### Attributes
# 最大体力
data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:1020}
# (近接)攻撃力
data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:300}
# 移動速度
data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.15}
# 防具値
data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:2}
# 防具強度
data modify storage asset: mob.Attributes append value {Name:generic.armor_toughness, Base:0}
# ノックバック耐性(0~1)
data modify storage asset: mob.Attributes append value {Name:generic.knockback_resistance, Base:1}
# 索敵範囲
data modify storage asset: mob.Attributes append value {Name:generic.follow_range, Base:60}
# 攻撃のノックバック(0~5)
# data modify storage asset: mob.Attributes append value {Name:generic.attack_knockback, Base:1}
# それぞれの詳しい仕様はwikiなどで調べてください
# 可読性や編集の手間を考慮しなければこれらを全て一つに纏めることも可能です
# Attribute Modifierというものも使用可能。ただし、UUIDを指定する必要がある(めんどい)
# data modify storage asset: mob.Attributes[{Name:generic.max_health}] append value {Modifiers:[{Amount:1,Operation:0,UUID:[I;1525,58721857,885,8867183],Name:"example_modifier"}]}
# Operation:0はn+x+y+z、Operation:1はn×(1+x+y+z)、Operation:2はn×(1+x)×(1+y)×(1+z) Nameは必須ではなさそう


### ArmorItems
# 防具立てを召喚してアイテムを持たせ、そのデータを代入します(座標は常時読み込みチャンク)
# summon armor_stand -2000.0 0.0 0.0 {Tags:["ItemHolder"]}
# /lootでloot_tableから装備させるか、/itemで直接持たせます
# loot replace entity @e[tag=ItemHolder,limit=1] armor.head loot asset:items/silver_unit/silver_banner
# item replace entity @e[tag=ItemHolder,limit=1] armor.chest with diamond_chestplate{Unbreakable:true} 1
# item replace entity @e[tag=ItemHolder,limit=1] armor.legs with diamond_leggings{Unbreakable:true} 1
# item replace entity @e[tag=ItemHolder,limit=1] armor.feet with diamond_boots{Unbreakable:true} 1
# 手にも持たせます
# 防具と同様に/lootか/itemで
# loot replace entity @e[tag=ItemHolder,limit=1] weapon.mainhand loot asset:items/silver_unit/true_white_banner
# item replace entity @e[tag=ItemHolder,limit=1] weapon.offhand with shield{Damage:256} 1
# 最後に、防具立ての防具のnbtと持っているアイテムのnbtをstorageに移し、killします
# data modify storage asset: mob.ArmorItems set from entity @e[tag=ItemHolder,limit=1] ArmorItems
# data modify storage asset: mob.HandItems set from entity @e[tag=ItemHolder,limit=1] HandItems
# kill @e[tag=ItemHolder,limit=1]
# 直接ArmorItemsなどにitemを突っ込んでも大丈夫です
# 防具のドロップ率を設定します。基本0で [足,脚,胸,頭]
data modify storage asset: mob merge value {HandItems: [{id: "minecraft:diamond_pickaxe", Count: 65b, tag: {Damage: 0, display: {Name: '"全能ノ一"'}, Enchantments: [{lvl: 5s, id: "sharpness"}, {lvl: 5s, id: "knockback"}, {lvl: 5s, id: "fire_aspect"}, {lvl: 5s, id: "efficiency"}, {lvl: 5s, id: "unbreaking"}, {lvl: 5s, id: "fortune"}]}}, {}], ArmorDropChances: [0.0f, 0.0f, 0.0f, 0.0f], ArmorItems: [{id: "minecraft:leather_boots", Count: 65b, tag: {Damage: 0, display: {color: 8339378, Name: '"終焉ヲ告ゲル者"'}, Enchantments: [{lvl: 0s, id: "protection"}, {lvl: 1s, id: "fire_protection"}, {lvl: 2s, id: "feather_falling"}, {lvl: 3s, id: "blast_protection"}, {lvl: 4s, id: "projectile_protection"}, {lvl: 5s, id: "respiration"}, {lvl: 6s, id: "aqua_affinity"}, {lvl: 7s, id: "thorns"}, {lvl: 8s, id: "depth_strider"}]}}, {id: "minecraft:leather_leggings", Count: 65b, tag: {Damage: 0, display: {color: 8339378, Name: '"終焉ヲ告ゲル者"'}, Enchantments: [{lvl: 0s, id: "protection"}, {lvl: 1s, id: "fire_protection"}, {lvl: 2s, id: "feather_falling"}, {lvl: 3s, id: "blast_protection"}, {lvl: 4s, id: "projectile_protection"}, {lvl: 5s, id: "respiration"}, {lvl: 6s, id: "aqua_affinity"}, {lvl: 7s, id: "thorns"}, {lvl: 8s, id: "depth_strider"}]}}, {id: "minecraft:leather_chestplate", Count: 65b, tag: {Damage: 0, display: {color: 8339378, Name: '"終焉ヲ告ゲル者"'}, Enchantments: [{lvl: 0s, id: "protection"}, {lvl: 1s, id: "fire_protection"}, {lvl: 2s, id: "feather_falling"}, {lvl: 3s, id: "blast_protection"}, {lvl: 4s, id: "projectile_protection"}, {lvl: 5s, id: "respiration"}, {lvl: 6s, id: "aqua_affinity"}, {lvl: 7s, id: "thorns"}, {lvl: 8s, id: "depth_strider"}]}}, {id: "minecraft:chorus_flower", Count: 65b, tag: {Enchantments: [{lvl: 20s, id: "minecraft:protection"}]}}]}
data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]
data modify storage asset: mob.HandDropChances set value [0.0F,0.0F]

data modify storage asset: mob.ActiveEffects set value [{Ambient: 0b, ShowIcon: 0b, ShowParticles: 0b, Duration: 2147483482, Id: 14, Amplifier: 127b}, {Ambient: 0b, ShowIcon: 0b, ShowParticles: 0b, Duration: 2147483482, Id: 8, Amplifier: 4b}, {Ambient: 0b, ShowIcon: 0b, ShowParticles: 0b, Duration: 2147483482, Id: 11, Amplifier: 1b}]



# 最後に、経験値騎乗にします
data modify storage _: _ set from storage asset: mob
data modify storage asset: mob set value {id:"experience_orb",Age:6000s}
data modify storage asset: mob.Passengers append from storage _: _
data remove storage _: _