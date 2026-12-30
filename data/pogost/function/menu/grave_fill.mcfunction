# Макрос (поля gl): заголовок и кнопки окна могилы
# рядом со своей могилой удаление не нужно: это делает «Выбросить всё»
scoreboard players operation #both pg_data = #near pg_data
scoreboard players operation #both pg_data += #own pg_data
$data modify storage pogost:tmp gd.title set value {text:"Могила №$(seq) · $(name)",color:"#9B7CFF",bold:true}
$data modify storage pogost:tmp gd.body append value {type:"minecraft:plain_message",width:300,contents:[{text:"$(x) $(y) $(z)",color:"#FF9F5A"},{text:" · $(dimname) · стопок: $(n) · уровней опыта: $(lvl)",color:"#8D99AE"}]}
execute if score #near pg_data matches 0 run data modify storage pogost:tmp gd.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Чтобы забрать или переложить вещи, подойдите к могиле.",color:"#8D99AE"}}
$execute if score #near pg_data matches 1 if score #own pg_data matches 1 run data modify storage pogost:tmp gd.actions append value {label:{text:"Забрать всё",color:"#5EDC8F",bold:true},tooltip:{text:"Вещи вернутся на свои места, а если они заняты — в свободные слоты"},width:300,action:{type:"minecraft:run_command",command:"trigger pogost set $(v2)"}}
$execute if score #near pg_data matches 1 run data modify storage pogost:tmp gd.actions append value {label:{text:"Открыть как сундук",color:"#FF9F5A",bold:true},tooltip:{text:"Брать и перекладывать вещи по одной"},width:300,action:{type:"minecraft:run_command",command:"trigger pogost set $(v3)"}}
$execute if score #near pg_data matches 1 if score #own pg_data matches 1 run data modify storage pogost:tmp gd.actions append value {label:{text:"Выбросить всё на землю",color:"#FFD166",bold:true},tooltip:{text:"Вещи и опыт выпадут рядом, могила исчезнет"},width:300,action:{type:"minecraft:run_command",command:"trigger pogost set $(v4)"}}
$data modify storage pogost:tmp gd.actions append value {label:{text:"Дать компас",color:"#7FE0F0",bold:true},tooltip:{text:"Компас, который указывает на эту могилу"},width:300,action:{type:"minecraft:run_command",command:"trigger pogost set $(v5)"}}
$execute if entity @s[tag=pg_op] unless score #both pg_data matches 2 run data modify storage pogost:tmp gd.actions append value {label:{text:"✖ Удалить могилу",color:"#FF6B6B",bold:true},tooltip:{text:"Вещи и опыт выпадут на месте могилы"},width:300,action:{type:"minecraft:run_command",command:"trigger pogost set $(v6)"}}
