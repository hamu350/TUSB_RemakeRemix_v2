#> skill:job/black_mage/cross_fire/apply/
### 雪玉をクロスファイアーにする


execute as @e[distance=0,type=snowball,limit=1] run function skill:job/black_mage/cross_fire/apply/snowball

### クロスファイアーの演出有効化
function skill:job/black_mage/cross_fire/schedule/

### 飛んでるやつの判定有効化
function skill:trigger/projectile/
