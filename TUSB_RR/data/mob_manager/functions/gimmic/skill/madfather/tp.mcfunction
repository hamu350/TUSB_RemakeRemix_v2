#> mob_manager:gimmic/skill/madfather/tp
# ホワイトライダーのスキル

me は背後に近づいた。

# @r tag add
    tag @r[distance=..128] add MadfatherTeleported
    # 背後がブロックなら同座標にTP
        execute at @p[tag=MadfatherTeleported] positioned ^ ^ ^-2 run tp @e[tag=Madfather,limit=1,sort=nearest] ~ ~2 ~ ~ ~
        execute at @p[tag=MadfatherTeleported] positioned ^ ^ ^-2 unless block ~ ~2 ~ #lib:air run tp @e[tag=Madfather,limit=1,sort=nearest] @p[tag=MadfatherTeleported]
    # デバフ
        effect give @a[tag=MadfatherTeleported] darkness 3 1
# tag remove
    execute as @a[tag=MadfatherTeleported] run tag @s remove MadfatherTeleported

# デバフを得る 
effect give @s slowness 4 20
effect give @s weakness 4 127

# 演出
playsound entity.warden.heartbeat voice @a[distance=..10] ~ ~ ~ 1 0.8
