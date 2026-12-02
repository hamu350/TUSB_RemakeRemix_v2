#> skill:trigger/hit/legacy/init
# レガシーアイテムの初期化

## 固定値20にする
execute store result storage tusb_remake: legacy int 1 run scoreboard players set _ TUSB 20
## プレイヤーの持っているアイテムに設定する
item modify entity @s weapon.mainhand lib:legacy
