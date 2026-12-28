#> mob_manager:gimmic/skill/white_rider/summon
# ホワイトライダーのスキル

me は背後に近づいた。
tag @r add MadfatherTeleported
execute at @p[tag=MadfatherTeleported] facing entity @p[tag=MadfatherTeleported] eyes run tp ~ ~ ~-1
execute at @s run effect give @s slowness 4 20
execute at @s run effect give @s weakness 4 212
execute at @s run effect give @p[tag=MadfatherTeleported] darkness 3 1
playsound entity.warden.heartbeat voice @a[distance=..10] ~ ~ ~ 1 0.8
execute as @e[tag=MadfatherTeleported] run tag @s remove MadfatherTeleported