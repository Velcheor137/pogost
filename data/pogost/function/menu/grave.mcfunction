# Макрос (id), от имени и на месте игрока: окно могилы с содержимым и действиями
scoreboard players set #ok pg_data 0
$execute store result score #ok pg_data run function pogost:menu/load {id:$(id)}
execute unless score #ok pg_data matches 1 run return 0
function pogost:menu/describe
data modify storage pogost:tmp gd set value {type:"minecraft:multi_action",body:[],actions:[],columns:1,pause:false,can_close_with_escape:true,after_action:"close",exit_action:{label:{text:"‹ Назад",color:"#FF9F5A"},width:300,action:{type:"minecraft:run_command",command:"trigger pogost set 3"}}}
execute if score #own pg_data matches 0 run data modify storage pogost:tmp gd.exit_action set value {label:{text:"‹ Назад",color:"#FF9F5A"},width:300,action:{type:"minecraft:run_command",command:"trigger pogost set 7"}}
function pogost:menu/grave_fill with storage pogost:tmp gl
# содержимое: значок (подсказка при наведении) и название
data modify storage pogost:tmp gi set value []
data modify storage pogost:tmp gi append from storage pogost:tmp gr.a[]
data modify storage pogost:tmp gi append from storage pogost:tmp gr.b[]
execute unless data storage pogost:tmp gi[0] run data modify storage pogost:tmp gd.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Вещей нет.",color:"#8D99AE"}}
function pogost:menu/item_next
data modify storage pogost:tmp gdm.d set from storage pogost:tmp gd
function pogost:menu/show with storage pogost:tmp gdm
