#> player_manager:custom_item/armor_stand/folklore/act
#
#

# テーブル入り口なら起動
fill 3 35 136 1 33 136 minecraft:air
fill 3 35 136 1 33 136 minecraft:end_gateway{ExactTeleport:1b,ExitPortal:{X:24,Y:18,Z:-1826},id:"minecraft:end_gateway"}

# 演出
tellraw @a {"translate": "%s は §a伝承の印板 §rを 使った！","with": [{"selector": "@s"}]}
tellraw @a {"translate": "§2テーブルマウンテン §6への扉が開いた！！！"}
playsound minecraft:entity.lightning_bolt.impact master @a[distance=..16] ~ ~100 ~ 1 1.68 1
