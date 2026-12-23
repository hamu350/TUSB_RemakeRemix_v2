#> skill:trigger/projectile/check/chaser/apply
# エンチェイス効果発動
### 矢のダメージを入れる
function score_damage:api/attack
data remove storage score_damage: Argument

### スキルの効果があれば付与
scoreboard players operation @s PotentialSkill = _ PotentialSkill
execute if score _ PotentialSkill matches 1.. run function skill:trigger/projectile/hit

data modify storage tusb_remake: chaser_invoked set value true
