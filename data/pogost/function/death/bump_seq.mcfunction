# Макрос (pid). Номер могилы этого игрока: счётчик только растёт
$scoreboard players add $(pid) pg_death_seq 1
$execute store result score #grave_seq pg_data run scoreboard players get $(pid) pg_death_seq
