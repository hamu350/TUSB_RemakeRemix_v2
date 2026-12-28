#> world_manager:dimension/cloudia/boss/reset
#
# 
#
# @within function world_manager:dimension/cloudia/boss/

# 読み込みを強制
forceload remove -1573 -133 -1565 -141

# boss用アマスタの召喚
kill @e[type=minecraft:armor_stand,tag=BossMarker.A]

data remove storage remake_remix: boss.shinen_king.phase
place template  -1573 135 -141 