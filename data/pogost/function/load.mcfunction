# Загрузка датапака (#minecraft:load): счётчики, настройки по умолчанию
scoreboard objectives add pg_admin dummy
scoreboard objectives add pg_data dummy
scoreboard objectives add pg_deaths minecraft.custom:minecraft.deaths
scoreboard objectives add pg_deaths_prev dummy
scoreboard objectives add pg_death_seq dummy
scoreboard objectives add pg_player_id dummy
scoreboard objectives add pg_grave_id dummy
scoreboard objectives add pg_owner_id dummy
scoreboard objectives add pg_grave_seq dummy
scoreboard objectives add pg_grave_day dummy
# чей игрок сейчас открыл могилу как сундук (на хитбоксе надгробия)
scoreboard objectives add pg_opener dummy
# меню: /trigger pogost (права не нужны), значения разбирает menu/handle
scoreboard objectives add pogost trigger
# последнее место, где игрока видели живым (track/update)
scoreboard objectives add pg_lx dummy
scoreboard objectives add pg_ly dummy
scoreboard objectives add pg_lz dummy
scoreboard objectives add pg_ldim dummy
scoreboard objectives add pg_lok dummy
scoreboard objectives add pg_trk dummy
# личные настройки игрока
scoreboard objectives add pg_p_init dummy
scoreboard objectives add pg_p_chat dummy
scoreboard objectives add pg_p_cmp dummy
scoreboard objectives add pg_p_fx dummy
scoreboard objectives add pg_p_snd dummy
scoreboard objectives add pg_p_hello dummy

# константы
scoreboard players set #ninety pg_data 90
scoreboard players set #ten pg_data 10
scoreboard players set #million pg_data 1000000

# значения по умолчанию: только при первом запуске
execute unless score #grave_enabled pg_admin matches 0..1 run scoreboard players set #grave_enabled pg_admin 1
execute unless score #counter pg_grave_id matches 0.. run scoreboard players set #counter pg_grave_id 0
execute unless score #counter pg_player_id matches 0.. run scoreboard players set #counter pg_player_id 0
# запоминание места: 0 выкл / 1 редко / 2 обычно / 3 часто; эффекты душ; опыт в могилах; кто включает могилы (0 все / 1 админы)
execute unless score #cfg_track pg_admin matches 0..3 run scoreboard players set #cfg_track pg_admin 2
execute unless score #cfg_fx pg_admin matches 0..1 run scoreboard players set #cfg_fx pg_admin 1
execute unless score #cfg_xp pg_admin matches 0..1 run scoreboard players set #cfg_xp pg_admin 1
execute unless score #cfg_swlock pg_admin matches 0..1 run scoreboard players set #cfg_swlock pg_admin 0

# keep_inventory должен соответствовать состоянию датапака
execute if score #grave_enabled pg_admin matches 1 run gamerule keep_inventory true
execute unless score #grave_enabled pg_admin matches 1 run gamerule keep_inventory false
function pogost:settings/apply_track

# приветствие отправляет tick: из load сообщение может не дойти до входящего игрока (MC-145442)
scoreboard players set #startup_pending pg_admin 1
