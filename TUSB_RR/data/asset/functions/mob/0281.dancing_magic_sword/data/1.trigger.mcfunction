#> asset:mob/0281.dancing_magic_sword/data/1.trigger
#↑このパスも変えてね
# 一括編集使うと楽。一回書き換えたらコピーすると更に楽

# asset:context {id:1}の部分を作るmobのidに変える(例(デイドラ):asset:context {id:10})
execute if data storage asset:context {id:281} run function asset:mob/0281.dancing_magic_sword/data/2.data_set
# functionの0281.dancing_magic_swordを変えたフォルダの名前にする(例:0010.deadra)踊る魔剣