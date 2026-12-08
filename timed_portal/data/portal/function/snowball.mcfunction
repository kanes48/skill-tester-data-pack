tag @s add used
tp @p -24.5 82 -13.5 150 20

# Heal player
effect give @p minecraft:saturation 2 20
effect give @p minecraft:regeneration 2 20

execute as @p run function kit:give/portal
execute as @p run function skilltester:timer/start {id:"portal"}