#> skill:job/knight/shinku_giri/schedule/
### 真空斬りの弾を飛ばす


data modify storage tusb_remake: _ set value false
execute as @e[type=snowball,tag=AerialBlast] at @s run function skill:job/knight/shinku_giri/schedule/fly

execute if data storage tusb_remake: {_:true} in minecraft:overworld run schedule function skill:job/knight/shinku_giri/schedule/ 1t
