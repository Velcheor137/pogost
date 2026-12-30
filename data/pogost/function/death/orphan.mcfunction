# Макрос (id): записи о могиле уже нет, убрать оставшееся надгробие
$function pogost:death/remove {id:$(id)}
tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Эта могила уже пуста.","color":"#8D99AE"}]
