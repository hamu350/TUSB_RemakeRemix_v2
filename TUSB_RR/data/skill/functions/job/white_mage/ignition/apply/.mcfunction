#> skill:job/white_mage/ignition/apply/

# 雪玉をイグニッションに
execute as @e[distance=0,type=snowball,limit=1] run function skill:job/white_mage/ignition/apply/snowball

# 発射時にも発動
execute as @e[distance=..8,type=#lib:mob,tag=Enemy,nbt=!{ActiveEffects:[{Id:23}]}] at @s run function skill:job/white_mage/ignition/schedule/hit

### ホーリーの演出有効化
function skill:job/white_mage/ignition/schedule/

### 飛んでるやつの判定有効化
function skill:trigger/projectile/
