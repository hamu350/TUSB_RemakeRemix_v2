#> world_manager:area/conquer/end
# エンド攻略


execute store result score _ UseEnderEye run data get storage tusb_remake: conquer.count.end
execute store result storage tusb_remake: conquer.count.end int 1 run scoreboard players add _ UseEnderEye 1
