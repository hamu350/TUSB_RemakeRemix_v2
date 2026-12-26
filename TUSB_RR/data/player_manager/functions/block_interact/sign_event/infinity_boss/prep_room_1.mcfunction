#> player_manager:block_interact/sign_event/infinity_boss/prep_room_1
# 準備部屋に移動

# conquer.countを取得
    execute store result score _ TUSB run data get storage tusb_remake: conquer.count.table_mountain

# 攻略島数確認
    execute if score _ TUSB matches 4.. run tag @s add InfinityBossArea

# tag削除
    # if conquer.count < 20
        execute if score _ TUSB matches ..3 run tag @s remove InfinityBossArea
        execute if score _ TUSB matches ..3 run tellraw @s [{"translate": "テーブルマウンテン","color": "dark_green"},{"translate": "の攻略が必要です！","color": "white"}]

# インベントリ確認
    execute if data entity @s Inventory[0] run tellraw @s {"text":"アイテム持ち込み不可エリアです！","color":"dark_red","bold":true}
    execute if entity @s[tag=InfinityBossArea] unless data entity @s Inventory[0] run tp @s -3050 0 0 270 0
    tag @s remove InfinityBossArea
