#> skill:job/summoner/heat_basin/schedule/hit
# あつあつタライが当たった時
### マルチヒット防止のエフェクト
effect give @s minecraft:saturation 10 127 true
### 燃やす
data modify entity @s Fire set value 40s

### ダメージを与える
function score_damage:api/attack
data remove storage score_damage: Argument

data modify storage tusb_remake: hit set value true
