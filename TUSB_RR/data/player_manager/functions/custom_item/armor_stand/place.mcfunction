#> player_manager:custom_item/armor_stand/place
# 看板との会話処理


execute as @e[distance=..6,tag=SignStand] at @s run function player_manager:custom_item/armor_stand/check

advancement revoke @s only player_manager:armor_stand/place
