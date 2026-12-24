#> skill:job/summoner/abyss/schedule/

data modify storage tusb_remake: _ set value false

execute as @e[type=falling_block,tag=Abyss] at @s run function skill:job/summoner/abyss/schedule/fly

execute if data storage tusb_remake: {_:true} run schedule function skill:job/summoner/abyss/schedule/ 1t
