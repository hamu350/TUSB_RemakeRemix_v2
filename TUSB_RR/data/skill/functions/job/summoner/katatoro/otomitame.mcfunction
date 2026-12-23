#> skill:job/summoner/katatoro/otomitame

execute at @e[type=#lib:mob,distance=..15,tag=!FinalPoint,limit=1,sort=nearest] run playsound entity.lightning_bolt.impact master @a[distance=..30] ~ ~ ~ 1 0 0
execute at @e[type=#lib:mob,distance=..15,tag=!FinalPoint,limit=1,sort=nearest] run playsound item.totem.use master @a[distance=..30] ~ ~ ~ 0.05 2 0
execute at @e[type=#lib:mob,distance=..15,tag=!FinalPoint,limit=4,sort=nearest] run particle dragon_breath ~ ~1 ~ 0.6 0.8 0.6 0.5 30 force
execute at @e[type=#lib:mob,distance=..15,tag=!FinalPoint,limit=4,sort=nearest] run particle witch ~ ~4 ~ 0.25 7 0.25 0.0 100 force
execute as @e[type=#lib:mob,distance=..15,tag=!FinalPoint,limit=8] run scoreboard players add @a[distance=..15] HealCount 2