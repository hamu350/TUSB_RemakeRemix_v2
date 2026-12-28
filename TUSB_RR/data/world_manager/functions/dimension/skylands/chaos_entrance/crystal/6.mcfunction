#> world_manager:dimension/skylands/chaos_entrance/crystal/6
#
# 深淵の王の討伐
#
# @within function world_manager:dimension/skylands/chaos_entrance/

data modify storage remake_remix: chaos_entrance.crystal[].6 set value true

tellraw @a {"translate": "Ⅵ 深淵ノ王の討伐","bold": true,"color": "dark_purple"}
