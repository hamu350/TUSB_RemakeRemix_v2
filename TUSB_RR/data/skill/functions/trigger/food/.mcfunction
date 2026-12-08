#> skill:trigger/food/
# 満腹度が回復した時


execute as @s[scores={CurrentMode=3220..3229}] run function skill:job/archer/wild_healing/eat
