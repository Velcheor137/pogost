# От имени и на месте игрока, использовавшего /trigger pogost. Значения:
#   1 меню; 2 включить/выключить могилы; 3 мои могилы; 5 мои настройки; 6 управление сервером; 31 закрыть открытую могилу
#   7 все могилы; 8 удалить ближайшую; 9 удалить все (вопрос); 10 удалить все — только админы
#   11-15 личные настройки; 21-24 настройки сервера (только админы)
#   от 1000000: действие × 1000000 + id могилы (menu/act)
scoreboard players operation #mv pg_data = @s pogost
scoreboard players set @s pogost 0
execute if score #mv pg_data matches 1000000.. run return run function pogost:menu/act
execute if score #mv pg_data matches 2 if score #cfg_swlock pg_admin matches 1 unless entity @s[tag=pg_op] run return run function pogost:settings/denied_switch
execute if score #mv pg_data matches 2 if score #grave_enabled pg_admin matches 1 run return run function pogost:menu/switch_off
execute if score #mv pg_data matches 2 run return run function pogost:menu/switch_on
execute if score #mv pg_data matches 3 run return run function pogost:menu/list {mode:0,from:999999}
execute if score #mv pg_data matches 5 run return run function pogost:settings/open_my
execute if score #mv pg_data matches 11..15 run return run function pogost:settings/personal
execute if score #mv pg_data matches 31 run return run function pogost:menu/close_chest
execute if score #mv pg_data matches 6 unless entity @s[tag=pg_op] run return run function pogost:settings/dialog_claim
execute if score #mv pg_data matches 7..10 unless entity @s[tag=pg_op] run return run function pogost:settings/denied
execute if score #mv pg_data matches 21..24 unless entity @s[tag=pg_op] run return run function pogost:settings/denied
execute if score #mv pg_data matches 6 run return run function pogost:settings/open_server
execute if score #mv pg_data matches 7 run return run function pogost:menu/list {mode:1,from:999999}
execute if score #mv pg_data matches 8 run return run function pogost:admin/delete_nearest
execute if score #mv pg_data matches 9 run return run function pogost:admin/delete_all_ask
execute if score #mv pg_data matches 10 run return run function pogost:admin/delete_all
execute if score #mv pg_data matches 21..24 run return run function pogost:settings/server
function pogost:menu/open
