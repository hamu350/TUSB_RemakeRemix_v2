#> skill:job/black_mage/ice_storm/apply/
### 雪玉をアイスストームにする


execute as @e[distance=0,type=snowball,limit=1] run function skill:job/black_mage/ice_storm/apply/snowball

### アイスストームの演出有効化
function skill:job/black_mage/ice_storm/schedule/

### 飛んでるやつの判定有効化
function skill:trigger/projectile/
