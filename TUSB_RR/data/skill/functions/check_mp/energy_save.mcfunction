#> skill:check_mp/energy_save
#


scoreboard players set _ TUSB 2
scoreboard players operation @s MPConsumption /= _ TUSB

tellraw @s {"text":"エナジーセーブの効果が切れた。","color":"gold"}
tag @s remove EnergySave
