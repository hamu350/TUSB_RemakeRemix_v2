#> skill:job/black_mage/thunder_bolt/schedule/
# サンダーボルトの範囲をテスト


execute store result score _ TUSB run time query gametime
execute as @e[type=arrow,tag=ThunderBolt] if score @s TUSB <= _ TUSB at @s run function skill:job/black_mage/thunder_bolt/schedule/test
