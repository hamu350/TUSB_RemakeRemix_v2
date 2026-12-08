#> skill:job/archer/ghast_cannon/schedule/blast
### ガストキャノンが弾ける


### 矢自体に当たったことにする
scoreboard players operation @s PotentialSkill = @s ProjectileSkill
function skill:job/archer/ghast_cannon/hit/

### 矢だったら消す
kill @s
