#> player_manager:block_interact/item_frame_event/table_mountain_capsule/
# ガチャガチャ回した


### エメラルドブロックが入っていたら、状態を記録or更新
execute as @e[type=item_frame,tag=Capsule,distance=..8,limit=1] if data entity @s Item{id:"minecraft:emerald_block"} run function player_manager:block_interact/item_frame_event/table_mountain_capsule/check

### 中身があるけどエメラルドブロックじゃないとき
execute as @e[type=item_frame,tag=Capsule,distance=..8,limit=1] if data entity @s Item unless data entity @s Item{id:"minecraft:emerald_block"} run function player_manager:block_interact/item_frame_event/table_mountain_capsule/return
