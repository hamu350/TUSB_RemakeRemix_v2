#> skill:job/archer/bird_strike/apply/arrow
### 矢をチェインアローにする


scoreboard players operation @s ProjectileSkill = _ ActivatedSkill

data modify entity @s Tags set value [BirdStrike,Arrow,Projectile,FlyingObject,Driftable,TypeChecked]
