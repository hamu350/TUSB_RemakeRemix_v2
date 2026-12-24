#> skill:job/white_mage/lullaby/
# ララバイ

# 演出
playsound entity.item.pickup master @a[distance=..16] ~ ~ ~ 1 2 0

# 発動
execute as @a[distance=..15] at @s run function skill:job/white_mage/lullaby/apply
