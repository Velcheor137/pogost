# Включить могилы на всём сервере
scoreboard players set #grave_enabled pg_admin 1
function pogost:settings/apply_track
gamerule keep_inventory true
tellraw @a [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Могилы включены: после смерти вещи будут ждать вас в могиле.","color":"#5EDC8F"}]
execute as @a[scores={pg_p_snd=1}] at @s run playsound minecraft:block.lever.click master @s ~ ~ ~ 1 1.5
execute as @a[scores={pg_p_snd=1}] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.7 1.6
