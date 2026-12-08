#> player_manager:item_use/firework/
# 花火を使った時


### エリトラ装備だったら消費を検証する
execute if data entity @s[gamemode=!creative] Inventory[{Slot:102b,id:"minecraft:elytra"}] run function player_manager:item_use/firework/damage

scoreboard players reset @s UseFireworkRocket
