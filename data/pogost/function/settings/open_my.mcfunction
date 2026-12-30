# Окно «Мои настройки» с текущими значениями
data modify storage pogost:tmp ms set value {chat_t:"выкл",chat_c:"#FF6B6B",cmp_t:"выкл",cmp_c:"#FF6B6B",fx_t:"выкл",fx_c:"#FF6B6B",snd_t:"выкл",snd_c:"#FF6B6B",hello_t:"выкл",hello_c:"#FF6B6B"}
execute if score @s pg_p_chat matches 1 run data modify storage pogost:tmp ms merge value {chat_t:"вкл",chat_c:"#5EDC8F"}
execute if score @s pg_p_cmp matches 1 run data modify storage pogost:tmp ms merge value {cmp_t:"вкл",cmp_c:"#5EDC8F"}
execute if score @s pg_p_fx matches 1 run data modify storage pogost:tmp ms merge value {fx_t:"вкл",fx_c:"#5EDC8F"}
execute if score @s pg_p_snd matches 1 run data modify storage pogost:tmp ms merge value {snd_t:"вкл",snd_c:"#5EDC8F"}
execute if score @s pg_p_hello matches 1 run data modify storage pogost:tmp ms merge value {hello_t:"вкл",hello_c:"#5EDC8F"}
function pogost:settings/dialog_my with storage pogost:tmp ms
