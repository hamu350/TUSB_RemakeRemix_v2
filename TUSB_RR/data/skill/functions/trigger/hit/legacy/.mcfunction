#> skill:trigger/hit/legacy/
# レガシーアイテムの消費判定

### 普段の演出
playsound minecraft:entity.wither.death master @a ~ ~ ~ 0.1 2 0
particle minecraft:end_rod ~ ~1.52 ~ 0.1 0.1 0.1 0.3 90 force

## もし最初の攻撃なら初期化してあげる
execute if data entity @s SelectedItem.tag{Legacy:true} run function skill:trigger/hit/legacy/init

## レガシーアイテムのカウントを１減らす
execute store result storage tusb_remake: legacy int 0.9999999999 run data get entity @s SelectedItem.tag.Legacy
## プレイヤーの持っているアイテムに設定する
execute unless data storage tusb_remake: {legacy:0} run item modify entity @s weapon.mainhand lib:legacy

## もしもカウントが残りわずかなら警告メッセージを出す！
execute unless data storage tusb_remake: {legacy:0} run title @s actionbar {"translate":"残り %s","color":"yellow","with": [{"storage": "tusb_remake:","nbt": "legacy"}]}

## もしもカウントが０ならアイテムの数を１つ減らす
execute if data storage tusb_remake: {legacy:0} run function skill:trigger/hit/legacy/break
