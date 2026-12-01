#> asset:mob/0281.dancing_magic_sword/summon/2.summon

# functionの0281.dancing_magic_swordの変えたフォルダの名前にする(例:0010.deadra)
function asset:mob/0281.dancing_magic_sword/data/2.data_set
# AiUtilを使ってmobを召喚します
data modify storage util: in set from storage asset: mob
function #util:spawn