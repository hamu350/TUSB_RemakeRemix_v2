#> skill:job/archer/wild_cooking/pufferfish
# フグを焼く


execute store result score _ TUSB run clear @s minecraft:pufferfish 1
execute if score _ TUSB matches 1.. run give @s minecraft:spider_eye{display:{Name:'"§r毒素"'}} 1
execute if score _ TUSB matches 1.. run data modify storage tusb_remake: cooked_state set value "strange"

execute if score _ TUSB matches ..0 run function skill:job/archer/wild_cooking/carrot
