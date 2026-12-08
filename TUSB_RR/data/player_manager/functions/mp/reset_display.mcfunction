#> player_manager:mp/reset_display
# 右側のMP表示のリセット


### 今ワールドにいるプレイヤーのMPは保存
execute as @a run scoreboard players operation @s TUSB = @s MP
### 全てのMPをリセット
scoreboard players reset * MP
### 保存したMPを返却
execute as @a run scoreboard players operation @s MP = @s TUSB

tellraw @a ["",{"selector":"@s"},{"text":" によってプレイヤーのMP表示がリセットされました。","bold":true}]
