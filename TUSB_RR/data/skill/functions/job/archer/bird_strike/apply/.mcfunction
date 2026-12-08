#> skill:job/archer/bird_strike/apply/
### 矢をバードストライクにする


# タグ判別追加
execute as @e[distance=0,tag=!BirdStrike,type=#lib:arrow,limit=1] run function skill:job/archer/bird_strike/apply/arrow

### バードストライクの演出有効化
function skill:job/archer/bird_strike/schedule/

### 飛んでるやつの判定有効化
function skill:trigger/projectile/
