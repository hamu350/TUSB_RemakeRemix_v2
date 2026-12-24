#> skill:job/summoner/abyss/schedule/attack

# バフ
effect give @a[distance=..24] haste 15 1 true
effect give @a[distance=..24] strength 15 5 true

# ダメージ
data modify storage score_damage: Argument set value {Damage:80.00,DamageType:"None"}
execute as @e[type=#lib:mob,tag=Enemy,distance=..24,limit=1,sort=nearest] run function score_damage:api/attack
data remove storage score_damage: Argument
