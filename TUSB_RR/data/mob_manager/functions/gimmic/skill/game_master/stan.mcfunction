#> mob_manager:gimmic/skill/game_master/su
#
# 
#
# @within function mob_manager:gimmic/skill/game_master/

# tellraw
    execute at @e[limit=1,tag=GM] run me 「...なんだこの引数は!?」
    execute at @e[limit=1,tag=GM] run tellraw @a[distance=..60,tag=GameMasterBattle] {"text": "GameMaster は混乱した！","color": "green"}
    execute at @e[limit=1,tag=GM] run tellraw @a[distance=..60,tag=GameMasterBattle] {"text":"[GM\uff1a\u30b2\u30fc\u30e0\u30e2\u30fc\u30c9\u3092\u30b5\u30d0\u30a4\u30d0\u30eb\u306b\u5909\u66f4\u3057\u307e\u3057\u305f\u3002]","italic":true,"color":"gray"}

    data merge entity @e[limit=1,tag=GM,distance=..60] {NoAI:true,NoGravity:1b,Silent:1b,Glowing:1b,Invulnerable:0b,CustomNameVisible:1b,Team:"Boss",Tags:["SkillMob","GM","GMSU"],CustomName:'[{"text":"k","color":"black","bold":true,"obfuscated":true},{"text":"GameMaster","color":"dark_red","bold":true},{"text":"k","color":"black","bold":true,"obfuscated":true}]',HandItems:[{id:"minecraft:bow",Count:1b,tag:{display:{Name:'{"text":"Barrett M82","color":"dark_red","bold":true}'},Enchantments:[{id:"minecraft:power",lvl:30s},{id:"minecraft:punch",lvl:5s}]}},{id:"minecraft:tipped_arrow",Count:64b,tag:{CustomPotionEffects:[{Id:7,Amplifier:3b,Duration:40},{Id:19,Amplifier:3b,Duration:40}],Potion:"minecraft:empty",CustomPotionColor:0}}],ArmorItems:[{id:"minecraft:leather_boots",Count:1b,tag:{display:{color:0},Enchantments:[{id:"minecraft:protection",lvl:0s}],AttributeModifiers:[{AttributeName:"generic.armor",Name:"generic.armor",Amount:0,Operation:0,UUID:[I;353225008,-742306204,-1623402677,849996791],Slot:"feet"}]}},{id:"minecraft:leather_leggings",Count:1b,tag:{display:{color:0},Enchantments:[{id:"minecraft:protection",lvl:0s}],AttributeModifiers:[{AttributeName:"generic.armor",Name:"generic.armor",Amount:0,Operation:0,UUID:[I;-1461316263,334184795,-1989742523,1344583384],Slot:"legs"}]}},{id:"minecraft:leather_chestplate",Count:1b,tag:{display:{color:0},Enchantments:[{id:"minecraft:protection",lvl:0s}],AttributeModifiers:[{AttributeName:"generic.armor",Name:"generic.armor",Amount:0,Operation:0,UUID:[I;-10536276,1103973605,-2051313520,-270381165],Slot:"chest"}]}},{id:"minecraft:player_head",Count:1b,tag:{Unbreakable:1b,SkullOwner:{Id:[I;-1195987567,1057639524,-1650354642,-1087895870],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMTU1NDhhZmM0YTQwYWZmNTBlYzUxYjViOGE5OTc5ZDA3ODkxN2JhNjA4NzNjMTQ4MGQ3YTExZjFkMWU0NzEwZCJ9fX0="}]}}}}],ActiveEffects:[{Id:14,Amplifier:1b,Duration:20000000,ShowParticles:0b}],Attributes:[{Name:generic.knockback_resistance,Base:1.0}]}

    scoreboard players set @e[limit=1,tag=GM] MobCastTime 0
