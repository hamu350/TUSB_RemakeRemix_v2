#> debug:menu/show
#
# デバッグメニューを表示
#
#

tellraw @s {"translate":"\n= デバッグメニュー =\n%1$s\n%2$s\n%3$s","with":[{"text":"・通常世界","hoverEvent":{"action": "show_text","contents": {"text":"初期地点"}},"clickEvent":{"action": "run_command","value": "/tp @s 0 4 2"} },{"text":"・デバッグ部屋","hoverEvent":{"action": "show_text","contents": {"text":""}},"clickEvent":{"action": "run_command","value": "/tp @s -1905 6 -175"} },{"text":"・スキル設定所","hoverEvent":{"action": "show_text","contents": {"text":""}},"clickEvent":{"action": "run_command","value": "/tp @s -2730 88 -382"} }]}
