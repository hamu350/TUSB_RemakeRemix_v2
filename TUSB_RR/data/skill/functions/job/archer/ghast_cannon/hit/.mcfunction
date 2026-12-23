#> skill:job/archer/ghast_cannon/hit/
# ブラストショットが直接当たった時

### 爆発演出
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 3 1 0
particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force

scoreboard players operation _ PotentialSkill = @s PotentialSkill

### リメイク：ダメージを平均化して少しアップ
execute if score _ PotentialSkill matches 3250 run data modify storage score_damage: Argument set value {Damage:10.00,DamageType:"Blast"}
execute if score _ PotentialSkill matches 3251..3259 run data modify storage score_damage: Argument set value {Damage:20.00,DamageType:"Blast"}

### ブラストショットのレベルに応じて呼び出し
execute if score _ PotentialSkill matches 3250 as @e[distance=..3,type=#lib:mob,tag=Enemy] run function score_damage:api/attack
data remove storage score_damage: Argument
execute if score _ PotentialSkill matches 3251..3259 as @e[distance=..6,type=#lib:mob,tag=Enemy] run function score_damage:api/attack
data remove storage score_damage: Argument

### サバイバルエリアなら爆発させる
execute if predicate world_manager:area/survival run function skill:job/archer/ghast_cannon/hit/blast
