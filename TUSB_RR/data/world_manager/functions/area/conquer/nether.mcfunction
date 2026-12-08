#> world_manager:area/conquer/nether
# ネザー攻略


execute store result score _ UseEnderEye run data get storage tusb_remake: conquer.count.nether
execute store result storage tusb_remake: conquer.count.nether int 1 run scoreboard players add _ UseEnderEye 1
