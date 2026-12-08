#> world_manager:event/rank/default
#
# イベント処理


scoreboard players operation #EventTimer Global = @s Random
function api:random/update
scoreboard players set _ TUSB 30
scoreboard players operation #EventTimer Global %= _ TUSB
scoreboard players add #EventTimer Global 30
