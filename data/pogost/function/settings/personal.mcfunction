# #mv = 11..15: переключить личную настройку и показать страницу снова
execute if score #mv pg_data matches 11 store success score @s pg_p_chat if score @s pg_p_chat matches 0
execute if score #mv pg_data matches 12 store success score @s pg_p_cmp if score @s pg_p_cmp matches 0
execute if score #mv pg_data matches 13 store success score @s pg_p_fx if score @s pg_p_fx matches 0
execute if score #mv pg_data matches 14 store success score @s pg_p_snd if score @s pg_p_snd matches 0
execute if score #mv pg_data matches 15 store success score @s pg_p_hello if score @s pg_p_hello matches 0
function pogost:settings/open_my
