#> skill:job/archer/decel_trap/schedule/
### ボミオストラップの効果判定


### システムマーカーに向きを保存
execute as 0-0-1-0-1 at @s run tp @s ~ ~ ~ ~5 0

data modify storage tusb_remake: _ set value false
execute as @e[type=snowball,tag=Decel] at @s run function skill:job/archer/decel_trap/schedule/check

execute if data storage tusb_remake: {_:true} in minecraft:overworld run schedule function skill:job/archer/decel_trap/schedule/ 1t
