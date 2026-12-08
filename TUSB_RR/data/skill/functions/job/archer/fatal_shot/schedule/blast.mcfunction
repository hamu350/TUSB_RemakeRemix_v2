#> skill:job/archer/fatal_shot/schedule/blast
### ガストキャノンが弾ける


### 矢自体に当たったことにする
scoreboard players operation @s PotentialSkill = @s ProjectileSkill
function skill:job/archer/fatal_shot/hit/

### 矢だったら消す
kill @s
