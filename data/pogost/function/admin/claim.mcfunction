# /function pogost:admin/claim — оператор открывает себе раздел «Управление сервером» (тег pg_op).
# Из консоли: /execute as <игрок> run function pogost:admin/claim
execute unless entity @s[type=minecraft:player] run return fail
tag @s add pg_op
tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Доступ администратора открыт.","color":"#5EDC8F"}]
function pogost:settings/open_server
