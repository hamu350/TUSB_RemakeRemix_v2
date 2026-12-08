#> skill:job/summoner/summon_petit_black/cast
# ぷちブラックを召喚


playsound minecraft:block.portal.travel master @a[distance=..32] ~ ~100 ~ 0.1 1.6 0.1
playsound minecraft:entity.enderman.stare master @a[distance=..32] ~ ~100 ~ 10 0.5 0.00001
particle minecraft:dragon_breath ~ ~ ~ 0.5 0.5 0.5 0.1 90 force

execute align xyz positioned ~0.5 ~ ~0.5 positioned ~ ~-1 ~ run function skill:job/summoner/summon_petit_black/place
