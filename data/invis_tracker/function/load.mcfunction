# This function will run on world loading or data pack loading

# Create the trigger scoreboard for findinvis command
scoreboard objectives add findinvis trigger

# Enable the trigger for all players
scoreboard players enable @a findinvis

# Confirmation message
tellraw @a ["",{"text":"[Invisibility Tracker] ","color":"gold"},{"text":"Datapack loaded! Use ","color":"white"},{"text":"/trigger findinvis","color":"aqua"},{"text":" to find invisible players nearby.","color":"white"}]