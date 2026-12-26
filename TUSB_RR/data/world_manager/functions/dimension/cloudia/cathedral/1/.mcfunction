#> world_manager:dimension/cloudia/cathedral/1/
#
# 
#
# @within function world_manager:dimension/cloudia/cathedral/schedule

# スポナー召喚
execute at @e[type=minecraft:armor_stand,tag=BossMarker.A] run function world_manager:dimension/cloudia/cathedral/1/summon

# 演出
title @a subtitle {"translate": ""}
title @a title {"translate": ""}

# loop開始
schedule function world_manager:dimension/cloudia/cathedral/1/schedule 1t
