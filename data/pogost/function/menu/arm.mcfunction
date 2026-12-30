# Раз в 4 тика: включить триггер меню всем; продолжить удаление далёких могил
scoreboard players set #t4 pg_data 0
scoreboard players enable @a pogost
execute if data storage pogost:graves ids[{del:1b}] run function pogost:admin/delete_queue
