#> player_manager:kill/abyss
#
# 奈落介錯
#
# @within function core:clock/skill_trigger/setup

# 軽減不可ダメージ
  # 引数を設定
    data modify storage score_damage: Argument set value {Damage:1024,EPF:0,BypassArmor:true,BypassResistance:true,DeathCause:'[{"translate":"%1$s fell out of the world"}]'}
  # 対象を実行者にしてfunctionを実行
    execute as @s run function score_damage:api/attack
data remove storage score_damage: Argument
  # 引数を明示的にリセット
