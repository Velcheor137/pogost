# От имени админа, на его месте
execute unless entity @e[type=minecraft:interaction,tag=pg_gv_hit,distance=..64] run return run tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"В радиусе 64 блоков могил нет.","color":"#8D99AE"}]
execute store result storage pogost:tmp g.id int 1 run scoreboard players get @e[type=minecraft:interaction,tag=pg_gv_hit,distance=..64,sort=nearest,limit=1] pg_grave_id
function pogost:admin/delete with storage pogost:tmp g
