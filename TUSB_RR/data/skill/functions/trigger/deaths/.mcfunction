#> skill:trigger/deaths/
# 死亡時


### サヨナラ
execute as @s[scores={CurrentMode=2240..2249}] at @s run function skill:job/ninja/sayonara/triggered
### リレイズ
execute as @s[tag=ReRaise] at @s run function skill:job/white_mage/raise/apply
