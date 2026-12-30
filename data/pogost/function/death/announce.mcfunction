# Макрос (x y z seq), от имени погибшего
data modify storage pogost:tmp dm set from storage pogost:tmp args.dim
function pogost:death/dimname
$tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Вы погибли. Вещи ждут в могиле №$(seq): ","color":"#FFD166"},{"text":"$(x) $(y) $(z)","color":"#FF9F5A"},{"text":", ","color":"#FFD166"},{"storage":"pogost:tmp","nbt":"dn","color":"#FFD166"}]
tellraw @s [{"text":"Правый клик по могиле — забрать всё. Shift + правый клик — посмотреть, что внутри.","color":"#8D99AE"}]
