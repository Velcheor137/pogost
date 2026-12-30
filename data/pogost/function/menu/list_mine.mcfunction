# Макрос (поля gl): строка списка «Мои могилы»
$data modify storage pogost:tmp gd.actions append value {label:[{text:"№$(seq) ",color:"#9B7CFF",bold:true},{text:" $(x) $(y) $(z)",color:"#FF9F5A"},{text:" · $(dimname) · стопок: $(n)",color:"#8D99AE"}],tooltip:{text:"Посмотреть, что внутри"},width:300,action:{type:"minecraft:run_command",command:"trigger pogost set $(v1)"}}
