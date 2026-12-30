# Макрос (id), от имени и на месте игрока: могила пуста
$function pogost:death/remove {id:$(id)}
tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Вы забрали всё. Покойся с миром, старая могила.","color":"#5EDC8F"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1
playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.6 1.4
