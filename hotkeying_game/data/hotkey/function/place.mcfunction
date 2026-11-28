execute store result score #r rand run random value 1..4
execute if score #r rand matches 1 run setblock ~ ~ ~ hay_block
execute if score #r rand matches 2 run setblock ~ ~ ~ stone
execute if score #r rand matches 3 run setblock ~ ~ ~ oak_log
execute if score #r rand matches 4 run setblock ~ ~ ~ dirt