#> player_manager:custom_item/armor_stand/folklore/ng
#
# 
#
# @within function player_manager:custom_item/armor_stand/folklore/

# 返す
tellraw @a {"translate": "%s は §a伝承の印板 §rを 使った！","with": [{"selector": "@s"}]}
tellraw @a {"translate": "§eしかし ここでは いみがなかった！"}
execute at @s run summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:armor_stand",Count:1,tag:{EntityTag:{id:"minecraft:armor_stand",Invisible:1b,Invulnerable:1b,NoGravity:1b,Tags:["SignStand","FolkLore","OverOnly","TypeChecked"]},RepairCost:1000000000,display:{Lore:['{"text":"§lソテイハ  キ§r§9ンドウ  マーキャ。","italic":false,"color":"blue"}','{"text":"§lローキリ  ド§r§9サンド  ベシテ。","italic":false,"color":"blue"}','{"text":"§lソブタツ  ウ§r§9ニウニ  ソブタツ。","italic":false,"color":"blue"}','{"text":"§lロルイケ  §r§9チャモロ  シラナイ......。","italic":false,"color":"blue"}'],Name:'{"text":"伝承の印板","italic":false,"color":"green"}'}}}}
