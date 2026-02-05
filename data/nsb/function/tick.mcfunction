#reset everyone's max health
execute as @a run attribute @s minecraft:max_health base set 20

#make sure everyone has the proper scoreboard values
scoreboard players add @a nsb_health 0
scoreboard players add @a nsb_food 0

#increment the counter by 1
scoreboard players add nsb_counter nsb_counter 1
scoreboard players operation nsb_counter nsb_counter %= nsb_80 nsb_counter

#if the counter has reached 0 again, do stuff
execute if score nsb_counter nsb_counter matches 0 as @a[scores={nsb_food=18.., nsb_health=..23}] run function nsb:heal

#also heal people who have no food score, as that means that their food value hasn't changed from the start of the game
execute if score nsb_counter nsb_counter matches 0 as @a[scores={nsb_health=..23}] unless entity @s[scores={nsb_food=0..}] run function nsb:heal

