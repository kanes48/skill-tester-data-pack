
execute as @e[tag=coin_active,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{left_rotation:[0.0f,0.0f,0.0f,-1.0f]}}

schedule function coinflip:flip/rotate_4 5t replace
