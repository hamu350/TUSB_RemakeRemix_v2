#> asset:mob/2401.lunaticrider/data/2.data_set

data remove storage asset: mob
data modify storage asset: mob set value {Passengers: [{Passengers: [{Particle: "portal", Radius: 1.0f, Passengers: [{ArmorDropChances: [0.085f, 0.085f, 0.085f, 0.085f], CustomName: '{"text":"Grumm"}', Health: 800.0f, ArmorItems: [{}, {}, {}, {id: "minecraft:player_head", Count: 1b, tag: {SkullOwner: {Id: [I; 1946982408, 368395934, -1883763283, -439833668], Properties: {textures: [{Value: "eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYmRjNTc1YzhiM2ExOTVmM2Q5YmU3YWE0ZTg4NDllNGMyNWZjZGE0YTM0N2I2YmVmZDA2ZGQ4NmY5ODhjYjY5NiJ9fX0="}]}}}}], Attributes: [{Base: 800, Name: "generic.max_health"}], Silent: 1b, id: "minecraft:pillager", ActiveEffects: [{ShowParticles: 0b, Duration: 20000, Id: 14, Amplifier: 0b}], HandItems: [{id: "minecraft:crossbow", Count: 1b, tag: {Enchantments: [{lvl: 30s, id: "minecraft:power"}, {lvl: 30s, id: "minecraft:punch"}, {lvl: 10s, id: "minecraft:multishot"}, {lvl: 10s, id: "minecraft:piercing"}, {lvl: 5s, id: "minecraft:quick_charge"}], Damage: 0}}, {id: "minecraft:tipped_arrow", Count: 64b, tag: {CustomPotionEffects: [{Duration: 180, Id: 17, Amplifier: 10b}, {Duration: 180, Id: 19, Amplifier: 10b}, {Duration: 180, Id: 20, Amplifier: 10b}, {Duration: 180, Id: 33, Amplifier: 10b}], CustomPotionColor: 10093567, Potion: "minecraft:empty"}}]}], Duration: 10000, id: "minecraft:area_effect_cloud"}], CustomName: '{"text":"ルナティックライダー","color":"dark_blue","bold":true}', Health: 300.0f, Attributes: [{Base: 300, Name: "generic.max_health"}, {Base: 40, Name: "generic.attack_damage"}], Silent: 1b, id: "minecraft:vex", ActiveEffects: [{ShowParticles: 0b, Duration: 4000000, Id: 14, Amplifier: 1b}]}], id: "minecraft:villager", Tags: ["Garbage"]}

# この下のコメント郡は無視！mobを編集する時には使うよ

### idを設定
# data modify storage asset: mob.id set value "skeleton"

### 体力等nbtを設定
# 体力
# data modify storage asset: mob.Health set value 450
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
# data modify storage asset: mob.PersistenceRequired set value true
# 名前
# data modify storage asset: mob.CustomName set value '{"text":"bold":true,"color":"dark_blue","text":"鋭角様"}'
# 名前を表示するか
# data modify storage asset: mob.CustomNameVisible set value true
# 死亡時のルートテーブル
# data modify storage asset: mob.DeathLootTable set value "empty"
# Tags
# data modify storage asset: mob.Tags set value ["example"]
# ポータルに入るまでのクールダウン。"CooldownRequired"というtagを付けているとこのnbtが0の時自動で消滅する
# data modify storage asset: mob.PortalCooldown set value 0
# スポナーから湧かせるための設定をします
# data modify storage asset: mob.custom_spawn_rules set value {sky_light_limit:{min_inclusive:0,max_inclusive:15},block_light_limit:{min_inclusive:0,max_inclusive:15}}
# 可読性や編集の手間を考慮しなければこれらを全て一つに纏めることも可能です


### ArmorItems
# 防具立てを召喚してアイテムを持たせ、そのデータを代入します(座標は常時読み込みチャンク)
# summon armor_stand -2000.0 0.0 0.0 {Tags:["ItemHolder"]}
# /lootでloot_tableから装備させるか、/itemで直接持たせます
# item replace entity @e[tag=ItemHolder,limit=1] armor.head with dragon_egg{Enchantments:[{id:"minecraft:protection",lvl:1s}]} 1
# item replace entity @e[tag=ItemHolder,limit=1] armor.chest with leather_chestplate{Unbreakable:1b,Enchantments:[{id:"minecraft:protection",lvl:1s}]} 1
# item replace entity @e[tag=ItemHolder,limit=1] armor.legs with leather_leggings{Unbreakable:1b,Enchantments:[{id:"minecraft:protection",lvl:1s}]} 1
# item replace entity @e[tag=ItemHolder,limit=1] armor.feet with leather_boots{Unbreakable:1b,Enchantments:[{id:"minecraft:protection",lvl:1s}]} 1
# 手にも持たせます
# 防具と同様に/lootか/itemで
# item replace entity @e[tag=ItemHolder,limit=1] weapon.mainhand with bow{display:{Name:'{"text":"sharpbow","color":"dark_blue","bold":true}'},Enchantments:[{id:"minecraft:power",lvl:35s}]} 1
# item replace entity @e[tag=ItemHolder,limit=1] weapon.offhand with shield{Damage:256} 1
# 最後に、防具立ての防具のnbtと持っているアイテムのnbtをstorageに移し、killします
# data modify storage asset: mob.ArmorItems set from entity @e[tag=ItemHolder,limit=1] ArmorItems
# data modify storage asset: mob.HandItems set from entity @e[tag=ItemHolder,limit=1] HandItems
# kill @e[tag=ItemHolder,limit=1]
# 直接ArmorItemsなどにitemを突っ込んでも大丈夫です
# 防具のドロップ率を設定します。基本0で [足,脚,胸,頭]
# data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]


