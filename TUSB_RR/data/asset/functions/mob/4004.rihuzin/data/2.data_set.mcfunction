#> asset:mob/4004.rihuzin/data/2.data_set

data remove storage asset: mob
data modify storage asset: mob set value {Passengers:[{Passengers:[{IsBaby:0b,Health:250.0f,Attributes:[{Base:250.0d,Name:"generic.max_health"},{Base:75.0d,Name:"generic.attack_damage"},{Base:1.0d,Name:"generic.knockback_resistance"}],HandItems:[{id:"minecraft:nether_quartz_ore",Count:1,tag:{Enchantments:[{lvl:25,id:"minecraft:knockback"},{lvl:25s,id:"minecraft:fire_aspect"}],display:{Name:'{"text":"かわ棘の頭巾"}'}}},{id:"minecraft:stone_sword",Count:0b,tag:{Enchantments:[{lvl:25s,id:"minecraft:knockback"},{lvl:25s,id:"minecraft:fire_aspect"}],display:{Name:'{"text":"アカヴィリ刀"}'}}}],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],CustomName:'{"text":"§4理不尽ﾉ使者"}',Passengers:[{CustomName:'{"text":"§4理不尽ﾉ使者"}',Item:{id:"minecraft:splash_potion",Count:1,tag:{CustomPotionEffects:[{Duration:72000,Id:11,Amplifier:-20b}]}},id:"minecraft:potion",CustomNameVisible:1b}],ArmorItems:[{id:"leather_boots",Count:1,tag:{Enchantments:[{lvl:30s,id:"minecraft:thorns"},{lvl:7s,id:"minecraft:depth_strider"}],display:{color:16711808,Name:'{"text":"かわ棘ブーツ"}'}}},{id:"leather_leggings",Count:1,tag:{Enchantments:[{lvl:30s,id:"minecraft:thorns"}],display:{color:16711808,Name:'{"text":"かわ棘のグリーヴ"}'}}},{id:"leather_chestplate",Count:1,tag:{Enchantments:[{lvl:30,id:"minecraft:thorns"}],display:{color:16711808,Name:'{"text":"かわ棘のキュイラス"}'}}},{id:"dragon_egg",Count:1,tag:{Enchantments:[{lvl:20,id:"minecraft:protection"},{lvl:1,id:"minecraft:aqua_affinity"},{lvl:1,id:"minecraft:bane_of_arthropods"}],display:{Name:'{"text":"三角頭巾"}'}}}],HandDropChances:[0.0f,0.0f],PersistenceRequired:1b,id:"minecraft:zombified_piglin",ActiveEffects:[{Duration:120000,Id:1,Amplifier:4b},{Duration:120000,Id:5,Amplifier:0},{Duration:120000,Id:8,Amplifier:10b},{Duration:120000,Id:10,Amplifier:0b},{Duration:12000000,Id:14,Amplifier:100b}],CustomNameVisible:1b}],Health:0.0f,ArmorItems:[{id:"iron_boots",Count:0b,tag:{Enchantments:[{lvl:100s,id:"minecraft:depth_strider"}]}},{},{},{}],Attributes:[{Base:0.0d,Name:"generic.max_health"},{Base:0.7d,Name:"generic.movement_speed"}],Silent:1b,id:"minecraft:chicken"}],Health:0.0f,DeathTime:19s,id:"minecraft:villager",ActiveEffects:[{Duration:400,Id:14,Amplifier:0b}]}
# 例：data modify storage asset: mob set value {Passengers: [{CustomName: '{"text":"デイドラ"}', CanBreakDoors: 1b, Health: 200.0f, ArmorItems: [{id: "minecraft:leather_boots", Count: 65b, tag: {display: {color: 16711935, Name: '{"text":"デイドラのブーツ"}'}, Damage: 0}}, {id: "minecraft:leather_leggings", Count: 65b, tag: {display: {color: 16711935, Name: '{"text":"デイドラのグリーヴ"}'}, Damage: 0}}, {id: "minecraft:leather_chestplate", Count: 65b, tag: {display: {color: 16711935, Name: '{"text":"デイドラのキュイラス"}'}, Damage: 0}}, {id: "minecraft:damaged_anvil", Count: 65b, tag: {display: {Name: '{"text":"デイドラの兜"}'}}}], Attributes: [{Base: 200.0d, Name: "generic.max_health"}, {Base: 1.0d, Name: "generic.knockback_resistance"}, {Base: 10.0d, Name: "generic.attack_damage"}], id: "minecraft:zombie", ActiveEffects: [{ShowParticles: 0b, Duration: 2000000000, Id: 14b, Amplifier: 1b}, {ShowParticles: 0b, Duration: 2000000000, Id: 12b, Amplifier: 1b}, {ShowParticles: 0b, Duration: 2000000000, Id: 1b, Amplifier: 4b}, {ShowParticles: 0b, Duration: 2000000000, Id: 8b, Amplifier: 10b}], HandItems: [{id: "minecraft:stone_sword", Count: 65b, tag: {display: {Name: '{"text":"アカヴィリ刀"}'}, Enchantmentsantments: [{lvl: 20s, id: "minecraft:fire_aspect"}, {lvl: 20s, id: "minecraft:knockback"}], Damage: 0}}], CustomNameVisible: 1b}], Health: 0.0f, DeathTime: 19s, Xp: 0, VillagerData: {profession: "minecraft:farmer", level: 1, type: "minecraft:plains"}, id: "minecraft:villager"}

# この下のコメント郡は無視！mobを編集する時には使うよ
### ActiveEffects
# 直接nbtを指定して追加します
#effect一覧
    #{Name:speed,id:1} 移動速度上昇 +lv*20%
    #{Name:slowness,id:2} 移動速度低下 -lv*15%
    #{Name:haste,id:3} 採掘速度上昇 +lv*20%
    #{Name:mining_fatigue,id:4} 採掘速度低下 1*0.3^lv
    #{Name:strength,id:5} 攻撃力上昇 +lv*3
    #{Name:instant_health,id:"minecraft:aqua_affinity"} 即時回復 2^lv*2
    #{Name:instant_damage,id:"minecraft:thorns"} 即時ダメージ 2^lv*3
    #{Name:jump_boost,id:8} 跳躍力上昇 1.25*(lv*0.5)
    #{Name:nausea,id:9} 吐き気
    #{Name:regeneration,id:10} 再生
    #{Name:resistance,id:11} 耐性 100-lv*20%
    #{Name:fire_resistance,id:12} 火炎耐性
    #{Name:water_breathing,id:13} 水中呼吸
    #{Name:invisibility,id:14} 透明化 player_manager:invisible
    #{Name:blindness,id:15} 盲目
    #{Name:night_vision,id:16} 暗視
    #{Name:hunger,id:17} 空腹
    #{Name:weakness,id:18} 弱体化 -lv*4
    #{Name:poison,id:19} 毒
    #{Name:wither,id:"minecraft:fire_aspect"} ウィザー
    #{Name:health_boots,id:21} 体力増強 +lv*4
    #{Name:absorption,id:22} 緩衝体力増加 +lv*4
    #{Name:saturation,id:23} 満腹度回復 +lv*1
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
    # 詳しくはwiki見てね！
# data modify storage asset: mob.ActiveEffects append value {Id:minecraft:aqua_affinity,Amplifier:1,Duration:600,ShowParticles:0b}
# data modify storage asset: mob.ActiveEffects append value {Id:5,Amplifier:4,Duration:600,ShowParticles:0b}
# 或いは...
# data modify storage asset: mob.ActiveEffects set value [{Id:minecraft:aqua_affinity,Amplifier:1,Duration:600,ShowParticles:0b},{Id:5,Amplifier:4,Duration:600,ShowParticles:0b}]
# このように一行に纏めることも可能。ただし、可読性は下がるかな
# Id,Amplifier,Duration,ShowIcon,ShowParticle,Ambient

