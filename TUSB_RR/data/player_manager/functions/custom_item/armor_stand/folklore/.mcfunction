#> player_manager:custom_item/armor_stand/folklore/
#
# 
#
# @within function player_manager:custom_item/armor_stand/sign

# テーブル近くか検知用アマスタ
summon minecraft:armor_stand ~ ~ ~ {Tags:["FolkLore.Act"],Invisible:1b,Invulnerable:1b}
execute positioned 2 33 134 if entity @e[type=minecraft:armor_stand,tag=FolkLore.Act,distance=..16] run function player_manager:custom_item/armor_stand/folklore/act
execute positioned 2 33 134 unless entity @e[type=minecraft:armor_stand,tag=FolkLore.Act,distance=..16] run function player_manager:custom_item/armor_stand/folklore/ng

# 片付け
kill @e[type=minecraft:armor_stand,tag=FolkLore.Act,distance=..32]
fill ~ ~ ~ ~ ~ ~ minecraft:air replace minecraft:birch_sign
fill ~ ~-1 ~ ~ ~-1 ~ minecraft:air replace minecraft:white_wool
