
execute as @e[tag=coin_active,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{left_rotation:[1.0f,0.0f,0.0f,0.0f]}}

schedule function coinflip:flip/rotate_2 5t replace
