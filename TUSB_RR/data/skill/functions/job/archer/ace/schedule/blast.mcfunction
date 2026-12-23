#> skill:job/archer/ace/schedule/blast

### 矢自体に当たったことにする

scoreboard players operation @s PotentialSkill = @s ProjectileSkill
function skill:job/archer/ace/hit/

### 矢だったら消す
kill @s
