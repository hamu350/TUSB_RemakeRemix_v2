#> skill:job/black_mage/shadow/loop/

# ダメージ
execute at @e[tag=ShadowPoint] as @e[distance=..15,type=#lib:mob,tag=Enemy] at @s run function skill:job/black_mage/shadow/schedule/target

# 演出
execute at @s[tag=ShadowPoint] run playsound block.end_portal.spawn master @a[distance=..20] ~ ~ ~ 0.1 1 0

# kill
kill @e[tag=ShadowPoint]
