#> skill:job/ninja/syungokusatsu/carrot/cast
#
# 杖発動

# 演出
playsound entity.ghast.hurt master @a[distance=..32] ~ ~ ~ 2 2 0.1

# すべてを消し去る
execute at @s as @e[tag=Enemy,distance=..15] run tag @s add Freeze
execute at @s as @e[tag=Enemy,distance=..15,team=!Boss] run data merge entity @s {NoAI:true,PortalCooldown:20}
