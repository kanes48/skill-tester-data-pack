scoreboard players operation #temp coin = #prediction coin

execute if score #temp coin matches 2 run function coinflip:select_pearl
execute if score #temp coin matches 1 run function coinflip:select_eye