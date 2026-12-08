
scoreboard objectives add coin dummy
scoreboard players set #busy coin 0

# Identify the displays
# tag f2fdb194-f576-42c5-83f4-509829ccd2ae add coin_a
# tag a735855d-aa2b-4d4c-933f-309ff5257e49 add coin_b
# 
# # Initially activate display A
# tag f2fdb194-f576-42c5-83f4-509829ccd2ae add coin_active
# tag a735855d-aa2b-4d4c-933f-309ff5257e49 remove coin_active
# 
# # Put both displays at exactly the same position
# tp f2fdb194-f576-42c5-83f4-509829ccd2ae 17.5 110.65625 -90.5
# tp a735855d-aa2b-4d4c-933f-309ff5257e49 17.5 110.65625 -90.5
# 
# # Display A visible
# data merge entity f2fdb194-f576-42c5-83f4-509829ccd2ae {start_interpolation:-1,transformation:{left_rotation:[0.7071068f,0.0f,0.0f,0.7071068f],scale:[1.0f,1.0f,1.0f]}}
# 
# # Display B hidden
# data merge entity a735855d-aa2b-4d4c-933f-309ff5257e49 {start_interpolation:-1,transformation:{left_rotation:[0.7071068f,0.0f,0.0f,0.7071068f],scale:[0.0f,0.0f,0.0f]}}

# a735855d-aa2b-4d4c-933f-309ff5257e49
# f2fdb194-f576-42c5-83f4-509829ccd2ae

scoreboard objectives add coin dummy

# Player prediction: 1 = PEARL, 2 = EYE
scoreboard players set #prediction coin 1

# Current streak
scoreboard players set #streak coin 0

scoreboard players add #best_streak coin 0

# Current money
scoreboard players set #money coin 1

scoreboard players set #money_multiplier coin 2