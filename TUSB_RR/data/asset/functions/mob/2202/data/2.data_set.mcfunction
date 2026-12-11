#> asset:mob/2202/data/2.data_set
data remove storage asset: mob

### idを設定
data modify storage asset: mob.id set value "skeleton"

### 体力等nbtを設定
# 体力
data modify storage asset: mob.Health set value 450
# 名前
data modify storage asset: mob.CustomName set value '{"text":"bold":true,"color":"yellow","text":"鋭角様"}'
# 死亡時のルートテーブル
data modify storage asset: mob.DeathLootTable set value "empty"
data modify storage asset: mob.custom_spawn_rules set value {sky_light_limit:{min_inclusive:0,max_inclusive:15},block_light_limit:{min_inclusive:0,max_inclusive:15}}
### Attributes
# 最大体力
data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:450}
### ArmorItems
summon armor_stand -2000.0 0.0 0.0 {Tags:["ItemHolder"]}
item replace entity @e[tag=ItemHolder,limit=1] armor.head with dragon_egg{Enchantments:[{id:"minecraft:protection",lvl:1s}]} 1
item replace entity @e[tag=ItemHolder,limit=1] armor.chest with leather_chestplate{Unbreakable:1b,Enchantments:[{id:"minecraft:protection",lvl:1s}],display:{color:16772608}} 1
item replace entity @e[tag=ItemHolder,limit=1] armor.legs with leather_leggings{Unbreakable:1b,Enchantments:[{id:"minecraft:protection",lvl:1s}],display:{color:16772608}} 1
item replace entity @e[tag=ItemHolder,limit=1] armor.feet with leather_boots{Unbreakable:1b,Enchantments:[{id:"minecraft:protection",lvl:1s}],display:{color:16772608}} 1
item replace entity @e[tag=ItemHolder,limit=1] weapon.mainhand with bow{display:{Name:'{"text":"sharpbow","color":"yellow","bold":true}'},Enchantments:[{id:"minecraft:power",lvl:30s}]} 1
data modify storage asset: mob.ArmorItems set from entity @e[tag=ItemHolder,limit=1] ArmorItems
data modify storage asset: mob.HandItems set from entity @e[tag=ItemHolder,limit=1] HandItems
kill @e[tag=ItemHolder,limit=1]
data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]
data modify storage asset: mob.HandDropChances set value [0.0F,0.0F]
data modify storage asset: mob.ActiveEffects append value {Id:14,Amplifier:126,Duration:-1,ShowParticles:0b}
