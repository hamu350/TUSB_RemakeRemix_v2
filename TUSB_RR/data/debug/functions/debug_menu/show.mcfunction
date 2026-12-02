#> debug:debug_menu/show
#
# デバッグメニューを表示
#
#

tellraw @s {"translate":"\n= デバッグメニュー =\n%1$s\n%2$s\n%3$s","with":[{"text":"・通常世界","hoverEvent":{"action": "show_text","contents": {"text":"初期地点"}},"clickEvent":{"action": "run_command","value": "/function debug:debug_menu/trigger/warp/1.skyland"} },{"text":"・デバッグ部屋","hoverEvent":{"action": "show_text","contents": {"text":""}},"clickEvent":{"action": "run_command","value": "/function debug:debug_menu/trigger/warp/2.cloudia"} },{"text":"・スキル設定所","hoverEvent":{"action": "show_text","contents": {"text":""}},"clickEvent":{"action": "run_command","value": "/tp @s -2730 88 -382"} }]}
