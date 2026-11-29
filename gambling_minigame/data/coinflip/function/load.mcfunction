scoreboard objectives add coinflip dummy

scoreboard objectives add coin dummy
scoreboard players set #busy coin 0

# Player prediction: 1 = PEARL, 2 = EYE
scoreboard players set #prediction coin 1

# Current streak
scoreboard players set #streak coin 0