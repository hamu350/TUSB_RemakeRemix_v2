#> mob_manager:boss/infinity_boss/bosswin/
# ボスが勝利した時実行

# プレイヤーを勝利させない
schedule clear mob_manager:boss/infinity_boss/schedule

# ボスバー消し
bossbar set infinity_boss visible false

# 敵、アイテム削除
execute at @e[type=armor_stand,tag=Boss_Marker.B] run kill @e[tag=Enemy,distance=..25]
execute at @e[type=armor_stand,tag=Boss_Marker.B] run kill @e[type=item,distance=..25]

# タグ外し
tag @a remove InfinityBossBattle

# ボスは消える
tag @e[tag=InfinityBoss] add Garbage

# ボス部屋解放
data modify storage tusb_remake: infinity_boss.battle set value 0b

# ボスボタン配置
setblock -3001 200 0 minecraft:stone_button[face=floor]

# 帰還看板配置
setblock -2996 199 0 minecraft:warped_sign[rotation=4]{Text1:'{"text":""}',Text2:'{"text":"帰還","bold":true,"color":"#FFFFFF"}',Text3:'{"text":"持ち帰れません","bold":true,"color":"red"}',Text4:'{"text":"※アイテムは","bold":true,"color":"red"}'}
