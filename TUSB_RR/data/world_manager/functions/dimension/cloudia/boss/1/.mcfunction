#> world_manager:dimension/cloudia/boss/1/
#
# 
#
# @within function world_manager:dimension/cloudia/boss/schedule

# スポナー召喚
execute at @e[type=minecraft:armor_stand,tag=BossMarker.A] run function world_manager:dimension/cloudia/boss/1/summon

# 演出
title @a subtitle {"translate": "§5§l--- §r§4§l第一波 §r§5§l---"}
title @a title {"translate": "§4§k|§c§k|§4§k|§d§k|§4§k|§r §5§l深淵ノ軍勢 §4§k|§d§k|§4§k|§c§k|§4§k|§r"}

# loop開始
schedule function world_manager:dimension/cloudia/boss/1/schedule 1t
