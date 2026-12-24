#> skill:job/white_mage/flower_gift/schedule/hit/1
# フラワーギフトが当たった時
item replace entity @s weapon.offhand with minecraft:poppy{display:{Name:'"白魔導士より愛を込めて"'}}

### リメイク：効果量アップ
attribute @s minecraft:generic.follow_range modifier add 0-0-b2-0-1 "FlowerGift" -0.65 multiply
