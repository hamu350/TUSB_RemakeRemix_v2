#> mob_manager:boss/game_master/bosswin/
# ボスが勝利した時実行

# プレイヤーを勝利させない
schedule clear mob_manager:boss/game_master/schedule

# 敵、アイテム削除
forceload add -2950 -71 -3000 -11

schedule function mob_manager:boss/game_master/reset 2t

# タグ外し
tag @a remove GameMasterBattle

execute as @a run attribute @s minecraft:generic.knockback_resistance modifier remove 3-1-4-6-2

schedule clear mob_manager:boss/game_master/bosswin/end
