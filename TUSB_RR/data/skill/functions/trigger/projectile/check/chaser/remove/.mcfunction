#> skill:trigger/projectile/check/chaser/remove/
# エンチェイス後の処理


data modify storage tusb_remake: chaser_owner set from entity @s Owner
execute as @a run function skill:trigger/projectile/check/chaser/remove/notify

### 発動したなら消す
kill @s
