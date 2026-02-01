# This function runs when a player uses /trigger findinvis

# Tag nearby players with invisibility effect (within 50 blocks)
tag @a[distance=0.1..50,nbt={effects:[{id:"minecraft:invisibility"}]}] add nearbyInvis

# Check if any invisible players were found and display results
execute if entity @a[tag=nearbyInvis] run tellraw @s ["",{"text":"[Invisibility Tracker] ","color":"gold"},{"text":"Invisible players nearby:","color":"white"}]
execute as @a[tag=nearbyInvis] run tellraw @a[scores={findinvis=1..}] ["  ",{"text":"• ","color":"gray"},{"selector":"@s","color":"red"}]

# If no invisible players found
execute unless entity @a[tag=nearbyInvis] run tellraw @s ["",{"text":"[Invisibility Tracker] ","color":"gold"},{"text":"No invisible players found nearby.","color":"white"}]

# Remove tags
tag @a remove nearbyInvis

# Reset the trigger
scoreboard players set @s findinvis 0
scoreboard players enable @s findinvis
