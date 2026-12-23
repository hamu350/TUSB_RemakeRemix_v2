#> debug:menu/show
#
# デバッグメニューを表示
#
#

tellraw @s {"translate":"\n= デバッグメニュー =\n%1$s | %2$s\n%3$s | %4$s | %5$s\n%6$s","with":[{"text":"通常世界","clickEvent":{"action": "run_command","value": "/tp @s 0 4 2"} },{"text":"スキル設定所","hoverEvent":{"action": "show_text","contents": {"text":""}},"clickEvent":{"action": "run_command","value": "/tp @s -2730 88 -382"} },{"text":"きのこ塔","hoverEvent":{"action": "show_text","contents": {"text":""}},"clickEvent":{"action": "run_command","value": "/tp @s 1287 67 209"} },{"text":"ガリバー山頂","hoverEvent":{"action": "show_text","contents": {"text":""}},"clickEvent":{"action": "run_command","value": "/tp @s 75 117 742"} },{"text":"テーブル幸福街","hoverEvent":{"action": "show_text","contents": {"text":""}},"clickEvent":{"action": "run_command","value": "/tp @s 37 114 -2229"} },{"text":"デバッグ部屋","hoverEvent":{"action": "show_text","contents": {"text":""}},"clickEvent":{"action": "run_command","value": "/tp @s -1905 6 -175"} }]}
