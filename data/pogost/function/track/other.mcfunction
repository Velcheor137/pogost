# Игрок в измерении не из ванили: его id хранится текстом в pogost:track other.p<id игрока>
execute store result storage pogost:tmp tk.pid int 1 run scoreboard players get @s pg_player_id
data modify storage pogost:tmp tk.dim set from entity @s Dimension
function pogost:track/other_store with storage pogost:tmp tk
