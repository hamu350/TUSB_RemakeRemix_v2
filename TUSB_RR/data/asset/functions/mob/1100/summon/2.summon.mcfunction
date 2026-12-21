#> asset:mob/1100/summon/2.summon
function asset:mob/1100/data/2.data_set
data modify storage util: in set from storage asset: mob
execute positioned ~ ~1 ~ run function #util:spawn
