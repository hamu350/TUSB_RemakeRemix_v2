#> world_manager:dimension/cloudia/brazil/apply_silent
# ブラジルワープ時のサイレンス付与


## スポナーにサイレントをつけて音バグ回避
execute in minecraft:overworld as @e[type=minecraft:spawner_minecart] run data modify entity @s Silent set value true
