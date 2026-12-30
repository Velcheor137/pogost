# Макрос (x y z dim), от имени игрока. Ставит могилу в указанном месте, если чанк ещё загружен.
# #gv_ovr и ovr сообщают death/spawn_parts измерение могилы: сам игрок уже в другом месте
$data modify storage pogost:tmp ovr set value {dim:"$(dim)"}
scoreboard players set #gv_ovr pg_data 1
$execute in $(dim) positioned $(x) $(y) $(z) if loaded ~ ~ ~ run function pogost:death/place
