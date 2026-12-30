# От имени сундука: опустошить и отправить под мир (kill выбросил бы вещи). Сброс id — чтобы его не приняли за новый сундук этой могилы
data modify entity @s Items set value []
scoreboard players reset @s pg_grave_id
tp @s ~ -1000 ~
