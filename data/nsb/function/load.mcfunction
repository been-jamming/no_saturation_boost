#reset all scoreboard entries
scoreboard objectives remove nsb_counter
scoreboard objectives remove nsb_health
scoreboard objectives remove nsb_next_health
scoreboard objectives remove nsb_food

#create a scoreboard entry for the player's current health
scoreboard objectives add nsb_health health

#create a scoreboard entry for the player's next health
scoreboard objectives add nsb_next_health dummy

#create a scoreboard entry that will increment by 1 every tick
scoreboard objectives add nsb_counter dummy

#create a scoreboard entry that will detect how hungry a player is
scoreboard objectives add nsb_food food

#set the counter to 0
scoreboard players add nsb_counter nsb_counter 0

#store a constant
scoreboard players set nsb_80 nsb_counter 80

#turn off natural health regeneration
gamerule natural_health_regeneration false

