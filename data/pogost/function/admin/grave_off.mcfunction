# Выключить могилы на всём сервере
scoreboard players set #grave_enabled pg_admin 0
function pogost:settings/apply_track
gamerule keep_inventory false
tellraw @a [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Могилы выключены: после смерти вещи выпадают как обычно.","color":"#FF6B6B"}]
execute as @a[scores={pg_p_snd=1}] at @s run playsound minecraft:block.lever.click master @s ~ ~ ~ 1 0.7
execute as @a[scores={pg_p_snd=1}] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.7 0.6
