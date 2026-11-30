#> mob_manager:gimmic/skill/game_master/8
#
# 
#
# @within function mob_manager:gimmic/skill/game_master/

# me
    execute as @e[tag=GM,limit=1] run me §l⑧
# title
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] times 10 30 10
    execute at @e[tag=GM,limit=1] run title @a[distance=..60,tag=GameMasterBattle] title {"translate": "§l§4８８８"}
# 武器変更
    data merge entity @e[limit=1,tag=GM] {HandItems:[{id:"minecraft:bow",Count:1b,tag:{display:{Name:'{"text":"Cue","color":"black","bold":true}'},Enchantments:[{id:"minecraft:punch",lvl:20s}]}},{id:"minecraft:tipped_arrow",Count:64b,tag:{CustomPotionEffects:[{Id:7,Amplifier:3b,Duration:60},{Id:2,Amplifier:4b,Duration:80},{Id:17,Amplifier:3b,Duration:80},{Id:25,Amplifier:4b,Duration:20}],Potion:"minecraft:empty",CustomPotionColor:0}}]}
# ノクバ耐性削除
    execute at @e[tag=GM,limit=1] as @a[distance=..60,tag=GameMasterBattle] run attribute @s minecraft:generic.knockback_resistance modifier add 3-1-4-6-2 "GM8" -1 multiply

# summon
    execute at @e[tag=GM,limit=1] run summon skeleton ~-1 ~ ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,CustomNameVisible:1b,Team:"Boss",Tags:["SkillMob","GMD"],CustomName:'[{"text":"k","color":"black","bold":true,"obfuscated":true},{"text":"GameMaster","color":"dark_red","bold":true},{"text":"k","color":"black","bold":true,"obfuscated":true}]',HandItems:[{id:"minecraft:bow",Count:1b,tag:{display:{Name:'{"text":"Barrett M82","color":"dark_red","bold":true}'},Enchantments:[{id:"minecraft:power",lvl:30s},{id:"minecraft:punch",lvl:5s}]}},{id:"minecraft:tipped_arrow",Count:64b,tag:{CustomPotionEffects:[{Id:7,Amplifier:3b,Duration:20},{Id:17,Amplifier:3b,Duration:80},{Id:25,Amplifier:4b,Duration:40}],Potion:"minecraft:empty",CustomPotionColor:0}}],ArmorItems:[{id:"minecraft:leather_boots",Count:1b,tag:{display:{color:0},Enchantments:[{id:"minecraft:protection",lvl:0s}],AttributeModifiers:[{AttributeName:"generic.armor",Name:"generic.armor",Amount:0,Operation:0,UUID:[I;-271781630,-456506324,-1174285556,1617193256],Slot:"feet"}]}},{id:"minecraft:leather_leggings",Count:1b,tag:{display:{color:0},Enchantments:[{id:"minecraft:protection",lvl:0s}],AttributeModifiers:[{AttributeName:"generic.armor",Name:"generic.armor",Amount:0,Operation:0,UUID:[I;-1925545867,-1617607539,-1263082450,2114348996],Slot:"legs"}]}},{id:"minecraft:leather_chestplate",Count:1b,tag:{display:{color:0},Enchantments:[{id:"minecraft:protection",lvl:0s}],AttributeModifiers:[{AttributeName:"generic.armor",Name:"generic.armor",Amount:0,Operation:0,UUID:[I;881186183,356141835,-1494133635,-1186168116],Slot:"chest"}]}},{}],ActiveEffects:[{Id:14,Amplifier:1b,Duration:20000000,ShowParticles:0b}],Attributes:[{Name:generic.knockback_resistance,Base:1.0}]}

summon minecraft:zombie ~ ~ ~ {CustomName:'[{"text":"奈落に落とせ！","color":"black"}]',CustomNameVisible:true,Health:1000f,IsBaby:true,Attributes:[{Name:"minecraft:generic.attack_knockback",Base:10},{Name:"minecraft:generic.max_health",Base:1000},{Name:"minecraft:generic.movement_speed",Base:0.3},{Name:"minecraft:generic.attack_damage",Base:25},{Name:"minecraft:generic.knockback_resistance",Base:-100}],ArmorItems:[{id:"minecraft:player_head",count:1,components:{"minecraft:custom_name":{text:"Billiard Ball 8",color:"gold",underlined:true,bold:true,italic:false},"minecraft:lore":[{text:"Custom Head ID: 7687",color:"gray",italic:false},{text:"www.minecraft-heads.com",color:"blue",italic:false}],"minecraft:profile":{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTg0ZGJjNmExMzk5YThiYWVlZThkZWE5MmY5MGQzOTgzMjljNjVlY2Y1ODhjYmNhM2Y3MTdhMWY0NDAzNTgzIn19fQ=="}]}}},{},{},{}]}
