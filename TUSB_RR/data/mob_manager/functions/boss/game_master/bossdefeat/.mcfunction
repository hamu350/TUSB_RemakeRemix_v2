#> mob_manager:boss/game_master/bossdefeat/
# ボスが敗北した時実行

# ボス部屋解放
data modify storage tusb_remake: game_master.battle set value 0b

# タグ外し
tag @a remove GameMasterBattle

execute at @e[limit=1,tag=GMend] run playsound minecraft:entity.ender_dragon.death hostile @a[distance=..60] ~ ~ ~ 0.5 1 0.5

execute as @e[limit=1,tag=GMend] at @s run me こんなものが出てくるなんて...チートとしか思えないな...

execute as @a run attribute @s minecraft:generic.knockback_resistance modifier remove 3-1-4-6-2

# 勝利宣言
tellraw @a {"text":"*§0kk§r§4GameMaster§0§kk§rは討伐された！"}

schedule clear mob_manager:boss/game_master/bosswin/end

data modify storage tusb_remake: game_master.live set value 0b

forceload add -2950 -71 -3000 -11

schedule function mob_manager:boss/game_master/allkill 2t

# ボスボタン配置
setblock -2990 71 -41 light_weighted_pressure_plate

# 帰還看板配置
setblock -2983 70 -41 minecraft:warped_sign[rotation=4]{GlowingText: 0b, Color: "black", Text4: '{"bold":true,"color":"red","text":"持ち帰れません"}', x: -2983, Text3: '{"bold":true,"color":"red","text":"※アイテムは"}', y: 70, Text2: '{"bold":true,"color":"#FFFFFF","text":"帰還"}', z: -41, Text1: '{"text":""}', id: "minecraft:sign"}

# 敵消し
execute as @e[type=armor_stand,tag=Boss_Marker.C] at @s run tag @e[distance=..60,tag=Enemy] add Garbage

# 報酬配置
function mob_manager:boss/game_master/bossdefeat/reward

# 討伐回数を加算
scoreboard players add GameMasterDefeated _ 1
