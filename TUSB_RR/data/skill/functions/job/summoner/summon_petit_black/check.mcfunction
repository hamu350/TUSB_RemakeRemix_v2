#> skill:job/summoner/summon_petit_black/check
# ぷちブラック吸い込み開始


### ぷちブラック吸い込み開始！
execute if entity @s[tag=PrePetitBlack,x_rotation=-90] run function skill:job/summoner/summon_petit_black/black/start

### ぷちブラック発動中
execute if entity @s[tag=!PrePetitBlack] run function skill:job/summoner/summon_petit_black/black/fall
