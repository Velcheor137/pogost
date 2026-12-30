# Ничего не удалось сохранить: запись удаляется, вещи остаются у игрока (keep_inventory)
function pogost:death/discard_tmp
data remove storage pogost:graves ids[-1]
tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Не удалось создать могилу, вещи остались у вас. Сообщите администратору: такого быть не должно.","color":"#FF6B6B"}]
