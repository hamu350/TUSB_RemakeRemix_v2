#> player_manager:inventory_event/force_vanishing
# プレイヤーのインベントリに入れたくないアイテムを削除する
# ここに消すアイテムを追加していく

clear @s minecraft:saddle{ForceVanishing:true}
clear @s minecraft:black_stained_glass_pane{ForceVanishing:true}

advancement revoke @s only player_manager:inventory_event/force_vanishing
