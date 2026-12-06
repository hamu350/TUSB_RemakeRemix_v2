#> player_manager:job/change/
# 職業変更の処理

## 職業変更
# 剣士
execute store result storage tusb_remake: _ int 1 run clear @s minecraft:paper{JobChange:true,Job:1} 0
execute unless data storage tusb_remake: {_:0} run function player_manager:job/load/knight
# 忍者
execute store result storage tusb_remake: _ int 1 run clear @s minecraft:paper{JobChange:true,Job:2} 0
execute unless data storage tusb_remake: {_:0} run function player_manager:job/load/ninja
# 狩人
execute store result storage tusb_remake: _ int 1 run clear @s minecraft:paper{JobChange:true,Job:3} 0
execute unless data storage tusb_remake: {_:0} run function player_manager:job/load/archer
# 白魔導士
execute store result storage tusb_remake: _ int 1 run clear @s minecraft:paper{JobChange:true,Job:4} 0
execute unless data storage tusb_remake: {_:0} run function player_manager:job/load/white_mage
# 黒魔導士
execute store result storage tusb_remake: _ int 1 run clear @s minecraft:paper{JobChange:true,Job:5} 0
execute unless data storage tusb_remake: {_:0} run function player_manager:job/load/black_mage
# 召喚士
execute store result storage tusb_remake: _ int 1 run clear @s minecraft:paper{JobChange:true,Job:6} 0
execute unless data storage tusb_remake: {_:0} run function player_manager:job/load/summoner

# スキルリセット
function player_manager:job/change/reset

clear @s minecraft:paper{JobChange:true}
advancement revoke @s only player_manager:inventory_event/job_change
