#> world_manager:dimension/skylands/chaos_entrance/crystal/
#
# 条件分岐
# 
# 

# 演出
tellraw @a {"translate": "§l§5混沌世界 §r§l§a入場条件のうち１つを達成した！"}

execute if data storage remake_remix: chaos_entrance.conditions[{1:true}] run function world_manager:dimension/skylands/chaos_entrance/crystal/1

execute if data storage remake_remix: chaos_entrance.conditions[{2:true}] run function world_manager:dimension/skylands/chaos_entrance/crystal/2

execute if data storage remake_remix: chaos_entrance.conditions[{3:true}] run function world_manager:dimension/skylands/chaos_entrance/crystal/3

execute if data storage remake_remix: chaos_entrance.conditions[{4:true}] run function world_manager:dimension/skylands/chaos_entrance/crystal/4

execute if data storage remake_remix: chaos_entrance.conditions[{5:true}] run function world_manager:dimension/skylands/chaos_entrance/crystal/5

execute if data storage remake_remix: chaos_entrance.conditions[{6:true}] run function world_manager:dimension/skylands/chaos_entrance/crystal/6

data remove storage remake_remix: chaos_entrance.conditions
