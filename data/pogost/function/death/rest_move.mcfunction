# Макрос (c i f). Слот вагонетки очищается, только если предмет действительно у игрока
$item replace entity @s container.$(f) from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_$(c),limit=1] container.$(i)
$execute if items entity @s container.$(f) * run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_$(c),limit=1] container.$(i) with minecraft:air
