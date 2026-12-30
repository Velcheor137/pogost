# Для администратора: /execute as <игрок> run function pogost:death/rescue
# Возвращает игроку его самую старую могилу, даже если надгробие пропало (например, после /kill)
execute store result storage pogost:tmp rs.pid int 1 run scoreboard players get @s pg_player_id
function pogost:death/rescue_next with storage pogost:tmp rs
