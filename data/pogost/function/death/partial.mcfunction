# Макрос (id left), от имени и на месте игрока: инвентарь полон, остаток ждёт в могиле
$tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Инвентарь полон, в могиле осталось стопок: $(left). Освободите место и нажмите на могилу ещё раз.","color":"#FFD166"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.8
$execute as @e[type=minecraft:text_display,tag=pg_gv_text,scores={pg_grave_id=$(id)}] run function pogost:death/refresh_text
