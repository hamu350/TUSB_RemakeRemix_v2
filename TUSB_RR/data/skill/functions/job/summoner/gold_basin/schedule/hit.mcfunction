#> skill:job/summoner/gold_basin/schedule/hit
# 金タライが当たった時
### マルチヒット防止のエフェクト
effect give @s minecraft:saturation 10 127 true

### ダメージを与える
function score_damage:api/attack
data remove storage score_damage: Argument

data modify storage tusb_remake: hit set value true
