# Пометить на удаление все могилы
execute unless data storage pogost:graves ids[0] run return run tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Могил нет.","color":"#8D99AE"}]
data modify storage pogost:graves ids[].del set value 1b
tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Все могилы удаляются, вещи выпадут на их местах.","color":"#5EDC8F"}]
function pogost:admin/delete_queue
