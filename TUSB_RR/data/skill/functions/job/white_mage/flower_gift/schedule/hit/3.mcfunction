#> skill:job/white_mage/flower_gift/schedule/hit/3
# フラワーギフトが当たった時
### 効果量が小さければ、上書きできるように消しておく
execute store result score _ TUSB run attribute @s minecraft:generic.follow_range modifier value get 0-0-b2-0-1 -100
execute if score _ TUSB matches ..94 run attribute @s minecraft:generic.follow_range modifier remove 0-0-b2-0-1

execute if score _ TUSB matches ..94 run item replace entity @s weapon.offhand with minecraft:blue_orchid{display:{Name:'"白魔導士より愛を込めて"'}}

### リメイク：効果量アップ
attribute @s minecraft:generic.follow_range modifier add 0-0-b2-0-1 "FlowerGift" -0.95 multiply
