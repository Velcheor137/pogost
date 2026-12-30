# Макрос (id), от имени админа. Помечает могилу на удаление; само удаление — admin/delete_queue
$execute unless data storage pogost:graves ids[{id:$(id)}] run return run function pogost:menu/gone
$data modify storage pogost:graves ids[{id:$(id)}].del set value 1b
tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Могила удаляется, вещи выпадут на её месте.","color":"#5EDC8F"}]
function pogost:admin/delete_queue
