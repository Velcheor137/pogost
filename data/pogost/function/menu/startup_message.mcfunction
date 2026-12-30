# Один раз после загрузки датапака
execute if score #grave_enabled pg_admin matches 1 run tellraw @a[scores={pg_p_hello=1}] [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Могилы включены: после смерти вещи ждут вас в могиле.","color":"#FFD166"}]
execute unless score #grave_enabled pg_admin matches 1 run tellraw @a[scores={pg_p_hello=1}] [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Могилы выключены: после смерти вещи выпадают как обычно.","color":"#FFD166"}]
tellraw @a[scores={pg_p_hello=1}] [{"text":" "},{"text":"[Открыть меню]","color":"#FF9F5A","bold":true,"click_event":{"action":"run_command","command":"/trigger pogost"},"hover_event":{"action":"show_text","value":"Могилы, настройки, управление"}},{"text":" или команда ","color":"#5C6370"},{"text":"/trigger pogost","color":"#8D99AE"}]
execute as @a[scores={pg_p_hello=1,pg_p_snd=1}] at @s run playsound minecraft:ui.toast.in master @s
