#> skill:job/archer/wild_cooking/cod
# 鱈を焼く


execute store result score _ TUSB run clear @s minecraft:cod 1
execute if score _ TUSB matches 1.. run give @s minecraft:cooked_cod 1
execute if score _ TUSB matches 1.. run data modify storage tusb_remake: cooked_state set value "good"

execute if score _ TUSB matches ..0 run function skill:job/archer/wild_cooking/salmon
