# Макрос (id x y z dim seq): компас к могиле, прежний заменяется
$clear @s minecraft:compass[minecraft:custom_data~{pg_grave:$(id)}]
function pogost:death/give_compass with storage pogost:tmp gr.cp
tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Компас к могиле у вас в инвентаре.","color":"#5EDC8F"}]
