# Блок под надгробием исчез: опустить надгробие на землю
scoreboard players set #gsteps pg_data 0
function pogost:death/settle
execute at @s run playsound minecraft:block.stone.place block @a[distance=..16] ~ ~ ~ 1 0.6
