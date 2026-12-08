#> skill:job/black_mage/weather/
# ウェザーを召喚


execute store result storage tusb_remake: raining byte 1 if predicate lib:weather/rain
execute if data storage tusb_remake: {raining:true} run weather clear
execute if data storage tusb_remake: {raining:false} run weather rain
