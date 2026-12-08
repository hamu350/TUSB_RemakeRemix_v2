#> skill:job/archer/wild_cooking/tropical_fish
# ニモを焼く


execute store result score _ TUSB run clear @s minecraft:tropical_fish 1
execute if score _ TUSB matches 1.. run give @s minecraft:orange_dye{display:{Name:'"§r天然着色料"'}} 1
execute if score _ TUSB matches 1.. run data modify storage tusb_remake: cooked_state set value "strange"

execute if score _ TUSB matches ..0 run function skill:job/archer/wild_cooking/pufferfish
