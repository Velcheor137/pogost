# Макрос (mode from): список могил, новые сверху, по 10. mode 0 — свои, 1 — все (админ); from — с какого индекса ids[] идти вниз
$scoreboard players set #mode pg_data $(mode)
$scoreboard players set #gi pg_data $(from)
execute store result score #gn pg_data if data storage pogost:graves ids[]
scoreboard players remove #gn pg_data 1
scoreboard players operation #gi pg_data < #gn pg_data
data modify storage pogost:tmp gd set value {type:"minecraft:multi_action",title:{text:"Мои могилы",color:"#9B7CFF",bold:true},body:[],actions:[],columns:1,pause:false,can_close_with_escape:true,after_action:"close",exit_action:{label:{text:"‹ Назад",color:"#FF9F5A"},width:300,action:{type:"minecraft:run_command",command:"trigger pogost set 1"}}}
execute if score #mode pg_data matches 1 run data modify storage pogost:tmp gd merge value {title:{text:"Все могилы"},columns:2,exit_action:{action:{command:"trigger pogost set 6"}}}
scoreboard players set #gfound pg_data 0
execute if score #gi pg_data matches 0.. run function pogost:menu/list_loop
execute if score #gfound pg_data matches 0 run data modify storage pogost:tmp gd.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Здесь могил нет.",color:"#8D99AE"}}
execute if score #gfound pg_data matches 1.. if score #mode pg_data matches 0 run data modify storage pogost:tmp gd.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Сначала новые. Нажмите на могилу, чтобы увидеть, что внутри.",color:"#8D99AE"}}
execute if score #gfound pg_data matches 1.. if score #mode pg_data matches 1 run data modify storage pogost:tmp gd.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Сначала новые. ✖ — удалить: вещи выпадут на месте могилы.",color:"#8D99AE"}}
execute if score #gfound pg_data matches 11.. run function pogost:menu/list_more
# multi_action требует хотя бы одну кнопку: пустой список показывается как notice
execute if score #gfound pg_data matches 0 run function pogost:menu/list_none
data modify storage pogost:tmp gdm.d set from storage pogost:tmp gd
function pogost:menu/show with storage pogost:tmp gdm
