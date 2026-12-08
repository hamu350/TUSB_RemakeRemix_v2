#> player_manager:show_text/login
#
#> リログ時メニュー表示
#
#

tellraw @s [{"translate":"= メニュー ="}]
scoreboard players enable @s ShowMenu
scoreboard players set @s ShowMenu 1
