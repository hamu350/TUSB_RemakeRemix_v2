#> skill:job/summoner/summon_petit_black/black/hit
# ぷちブラックが当たった処理
### マルチヒット防止のエフェクト
effect give @s minecraft:saturation 10 127 true

### ダメージを与える
function score_damage:api/attack
data remove storage score_damage: Argument
