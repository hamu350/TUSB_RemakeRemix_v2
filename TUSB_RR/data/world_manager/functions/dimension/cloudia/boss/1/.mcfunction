#> world_manager:dimension/cloudia/boss/1/
#
# 
#
# @within function world_manager:dimension/cloudia/boss/schedule

# スポナー召喚
function world_manager:dimension/cloudia/boss/1/summon

# 演出
title @a[distance=..64] times 10 50 10
title @a[distance=..64] subtitle {"translate": "§5§l--- §r§4§l第一波 §r§5§l---"}
title @a[distance=..64] title {"translate": "§4§k|§c§k|§4§k|§d§k|§4§k|§r §5§l深淵ノ軍勢 §4§k|§d§k|§4§k|§c§k|§4§k|§r"}

# loop開始
schedule function world_manager:dimension/cloudia/boss/1/schedule 1t
