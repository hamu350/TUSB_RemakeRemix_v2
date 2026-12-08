#> skill:job/black_mage/thunder_bolt/schedule/invoke/all
# サンダーボルトの範囲をテスト


execute positioned ~-5 ~-5 ~-5 as @e[dx=10,dy=20,dz=10,type=#lib:mob,tag=Enemy] at @s run function skill:job/black_mage/thunder_bolt/schedule/invoke/apply
