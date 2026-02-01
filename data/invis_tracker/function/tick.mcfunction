# This function runs every tick

# Check if any player has used the trigger
execute as @a[scores={findinvis=1..}] run function invis_tracker:find_invisible

# Re-enable the trigger for all players
scoreboard players enable @a findinvis