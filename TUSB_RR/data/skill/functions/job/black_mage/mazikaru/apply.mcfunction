#> skill:job/black_mage/mazikaru/apply

# ダメージ
data modify storage score_damage: Argument set value {Damage:50.00,DamageType:"None"}
function score_damage:api/attack
data remove storage score_damage: Argument

# 演出
particle end_rod ~ ~1 ~ 0.3 5 0.3 0.1 100 force @a[distance=..8]
playsound entity.illusioner.prepare_blindness master @a[distance=..16] ~ ~ ~ 2 1 0
particle enchant ~ ~1.5 ~ 0.1 0.1 0.1 1 90 force @a[distance=..8]

# 成功フラグ
data modify storage tusb_remake: drain_result set value true
