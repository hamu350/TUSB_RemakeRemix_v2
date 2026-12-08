#> skill:job/archer/blast_shot/schedule/blast
### ブラストショットが弾ける


### 矢自体に当たったことにする
scoreboard players operation @s PotentialSkill = @s ProjectileSkill
function skill:job/archer/blast_shot/hit/

### 矢だったら消す
kill @s
