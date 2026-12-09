#> asset:mob/4805.masterskeleton/data/2.data_set

data remove storage asset: mob


### idを設定
data modify storage asset: mob.id set value "skeleton"

### 体力等nbtを設定
# 体力
data modify storage asset: mob.Health set value 650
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
data modify storage asset: mob.CustomName set value '{"text":"§6マスタースケルトン"}'
# 名前を表示するか
# data modify storage asset: mob.CustomNameVisible set value true
# 死亡時のルートテーブル
data modify storage asset: mob.DeathLootTable set value "empty"
# Tags
# data modify storage asset: mob.Tags set value ["example"]
# ポータルに入るまでのクールダウン。"CooldownRequired"というtagを付けているとこのnbtが0の時自動で消滅する
# data modify storage asset: mob.PortalCooldown set value 0
# 可読性や編集の手間を考慮しなければこれらを全て一つに纏めることも可能です


### Attributes
# 最大体力
data modify storage asset: mob.Attributes append value {Name:generic.max_health, Base:650}
# (近接)攻撃力
data modify storage asset: mob.Attributes append value {Name:generic.attack_damage, Base:50}
# 移動速度
data modify storage asset: mob.Attributes append value {Name:generic.movement_speed, Base:0.25}
# 防具値
# data modify storage asset: mob.Attributes append value {Name:generic.armor, Base:20}
# 防具強度
# data modify storage asset: mob.Attributes append value {Name:generic.armor_toughness, Base:12}
# ノックバック耐性(0~1)
data modify storage asset: mob.Attributes append value {Name:generic.knockback_resistance, Base:1}
# 索敵範囲
# data modify storage asset: mob.Attributes append value {Name:generic.follow_range, Base:64}
# 攻撃のノックバック(0~5)
# data modify storage asset: mob.Attributes append value {Name:generic.attack_knockback, Base:1}
# それぞれの詳しい仕様はwikiなどで調べてください
# 可読性や編集の手間を考慮しなければこれらを全て一つに纏めることも可能です
# Attribute Modifierというものも使用可能。ただし、UUIDを指定する必要がある(めんどい)
# data modify storage asset: mob.Attributes[{Name:generic.max_health}] append value {Modifiers:[{Amount:1,Operation:0,UUID:[I;1525,58721857,885,8867183],Name:"example_modifier"}]}
# Operation:0はn+x+y+z、Operation:1はn×(1+x+y+z)、Operation:2はn×(1+x)×(1+y)×(1+z) Nameは必須ではなさそう


### ArmorItems
# 防具立てを召喚してアイテムを持たせ、そのデータを代入します(座標は常時読み込みチャンク)
summon armor_stand -2000.0 0.0 0.0 {Tags:["ItemHolder"]}
# /lootでloot_tableから装備させるか、/itemで直接持たせます
# loot replace entity @e[tag=ItemHolder,limit=1] armor.head loot asset:items/silver_unit/silver_banner
item replace entity @e[tag=ItemHolder,limit=1] armor.chest with golden_chestplate{Unbreakable:true,Enchantments:[{lvl:50s,id:protection},{lvl:10s,id:fire_protection},{lvl:20s,id:fire_protection},{lvl:127s,id:blast_protection},{lvl:2s,id:"thorns"},{lvl:5s,id:aqua_affinity},{lvl:50s,id:unbreaking}]} 1
item replace entity @e[tag=ItemHolder,limit=1] armor.legs with golden_leggings{Unbreakable:true,Enchantments:[{lvl:50s,id:protection},{lvl:10s,id:fire_protection},{lvl:20s,id:fire_protection},{lvl:127s,id:blast_protection},{lvl:2s,id:"thorns"},{lvl:5s,id:aqua_affinity},{lvl:50s,id:unbreaking}]} 1
item replace entity @e[tag=ItemHolder,limit=1] armor.feet with golden_boots{Unbreakable:true,Enchantments:[{lvl:50s,id:protection},{lvl:10s,id:fire_protection},{lvl:20s,id:fire_protection},{lvl:127s,id:blast_protection},{lvl:2s,id:"thorns"},{lvl:5s,id:aqua_affinity},{lvl:50s,id:unbreaking}]} 1
# 手にも持たせます
# 防具と同様に/lootか/itemで
item replace entity @e[tag=ItemHolder,limit=1] weapon.mainhand with golden_sword{Enchantments:[{lvl:10s,id:sharpness},{lvl:10s,id:knockback},{lvl:20s,id:fire_aspect}],display:{Name:'{"text":"§6指揮官の剣§r"}'}} 1
# item replace entity @e[tag=ItemHolder,limit=1] weapon.offhand with shield{Damage:256} 1
# 最後に、防具立ての防具のnbtと持っているアイテムのnbtをstorageに移し、killします
data modify storage asset: mob.ArmorItems set from entity @e[tag=ItemHolder,limit=1] ArmorItems
data modify storage asset: mob.HandItems set from entity @e[tag=ItemHolder,limit=1] HandItems
kill @e[tag=ItemHolder,limit=1]
# 直接ArmorItemsなどにitemを突っ込んでも大丈夫です
# 防具のドロップ率を設定します。基本0で [足,脚,胸,頭]
data modify storage asset: mob.ArmorDropChances set value [0.0F,0.0F,0.0F,0.0F]



### Passengers
# 一番面倒です
# まず、mobデータを避難させます
data modify storage _: _ set from storage asset: mob
# 次に、乗せたいmobがasset mobの場合dataを呼び出します
# 0001.the_white
# data modify storage asset:context id set value 1
# function #asset:mob/get_data
# 呼び出したdataを避難させたdataのPassengersに追加します
# data modify storage _: _.Passengers append from storage asset: mob
# 最後にmobデータを戻す...といきたいところですが、他にも乗せたいmobがいる場合はこのまま続けます
# 次のmobのためにmobデータを一度破棄します
# data remove storage asset: mob
# 次のmobがasset mobなら先程の手順を繰り返します。そうでなければ、直接nbtを指定します
# 今回はAECを騎乗させることにします(なんということでしょう、これまでやってきたことを繰り返すことになります)
data modify storage _: _.Passengers set value [{}]
data modify storage _: _.Passengers[0].id set value "minecraft:spawner_minecart"
data modify storage _: _.Passengers[0].Invulnerable set value true
data modify storage _: _.Passengers[0] merge value {RequiredPlayerRange:64,Delay:-1,SpawnCount: 1s, MinSpawnDelay:100, MaxSpawnDelay:300}
function asset:mob/0010.deadra/data/2.data_set
data modify storage _: _.Passengers[0].SpawnPotentials append value {data:{entity:{}},weight:1}
data modify storage _: _.Passengers[0].SpawnPotentials[-1].data.entity set from storage asset: mob
function asset:mob/0038.cute_thorn/data/2.data_set
data modify storage _: _.Passengers[0].SpawnPotentials append value {data:{entity:{}},weight:1}
data modify storage _: _.Passengers[0].SpawnPotentials[-1].data.entity set from storage asset: mob
function asset:mob/0100.triangle_sama/data/2.data_set
data modify storage _: _.Passengers[0].SpawnPotentials append value {data:{entity:{}},weight:1}
data modify storage _: _.Passengers[0].SpawnPotentials[-1].data.entity set from storage asset: mob

# 最後に、mobデータを戻して避難用storageを削除します
data modify storage asset: mob set from storage _: _
data remove storage _: _

# 最後に、経験値騎乗にします
data modify storage _: _ set from storage asset: mob
data modify storage asset: mob set value {id:"experience_orb",Age:6000s}
data modify storage asset: mob.Passengers append from storage _: _
data remove storage _: _