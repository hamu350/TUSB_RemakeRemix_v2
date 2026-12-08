#> skill:job/summoner/summon_balloon/schedule/
### サモンバルーンの発射の音


data modify storage tusb_remake: _ set value false
execute as @e[type=arrow,tag=YouCanFly] at @s run function skill:job/summoner/summon_balloon/schedule/check

execute if data storage tusb_remake: {_:true} in minecraft:overworld run schedule function skill:job/summoner/summon_balloon/schedule/ 1t
