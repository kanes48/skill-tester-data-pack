
scoreboard players set #busy coin 1

# Move active display up by 0.5 blocks
execute as @e[tag=coin_active,limit=1] run data merge entity @s {teleport_duration:5}
execute as @e[tag=coin_active,limit=1] at @s run tp @s ~ ~0.5 ~

schedule function coinflip:flip/rotate_1 5t replace
