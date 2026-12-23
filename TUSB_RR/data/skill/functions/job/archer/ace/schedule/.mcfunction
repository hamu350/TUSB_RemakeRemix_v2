#> skill:job/archer/ace/schedule/

data modify storage tusb_remake: _ set value false
execute as @e[type=arrow,tag=Ace] at @s run function skill:job/archer/ace/schedule/fly

execute if data storage tusb_remake: {_:true} run schedule function skill:job/archer/ace/schedule/ 1t
