# /function pogost:admin/unclaim — убрать доступ администратора
execute unless entity @s[type=minecraft:player] run return fail
tag @s remove pg_op
tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Доступ администратора убран.","color":"#8D99AE"}]
