#> mob_manager:boss/game_master/bosswin/
# ボスが勝利した時実行

# プレイヤーを勝利させない
schedule clear mob_manager:boss/game_master/schedule

# ボスバー消し
bossbar set game_master visible false

# 敵、アイテム削除

forceload add -2950 -71 -3000 -11

schedule function mob_manager:boss/game_master/allkill 2t

# タグ外し
tag @a remove GameMasterBattle

execute as @a run attribute @s minecraft:generic.knockback_resistance modifier remove 3-1-4-6-2

schedule clear mob_manager:boss/game_master/bosswin/end

# ボス部屋解放
data modify storage tusb_remake: game_master.battle set value 0b

data modify storage tusb_remake: game_master.live set value 0b

# ボスボタン配置
setblock -2990 71 -41 light_weighted_pressure_plate

# 帰還看板配置
setblock -2983 70 -41 minecraft:warped_sign[rotation=4]{GlowingText: 0b, Color: "black", Text4: '{"bold":true,"color":"red","text":"持ち帰れません"}', x: -2983, Text3: '{"bold":true,"color":"red","text":"※アイテムは"}', y: 70, Text2: '{"bold":true,"color":"#FFFFFF","text":"帰還"}', z: -41, Text1: '{"text":""}', id: "minecraft:sign"}
