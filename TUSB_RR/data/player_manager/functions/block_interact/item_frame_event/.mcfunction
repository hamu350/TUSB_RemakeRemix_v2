#> player_manager:block_interact/item_frame_event/
# 額縁との対話処理


## テーブルマウンテンのガチャガチャだったら
execute if entity @s[advancements={player_manager:block_interact/item_frame_event={table_mountain_capsule=true}}] run function player_manager:block_interact/item_frame_event/table_mountain_capsule/


advancement revoke @s only player_manager:block_interact/item_frame_event
