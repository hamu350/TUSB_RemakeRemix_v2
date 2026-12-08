#> skill:job/archer/ghast_cannon/apply/arrow
### 矢をガストキャノンにする


### ガストキャノンのレベルを追加
scoreboard players operation @s ProjectileSkill = _ ActivatedSkill

### 
data modify entity @s Tags set value [GhastCannon,Arrow,Projectile,FlyingObject,Driftable,TypeChecked]
data modify entity @s damage set value 0d
data modify entity @s NoGravity set value true
