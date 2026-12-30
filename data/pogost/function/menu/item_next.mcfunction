# Рекурсия по списку gi: строка содержимого в окне могилы
execute unless data storage pogost:tmp gi[0] run return 0
data modify storage pogost:tmp gd.body append value {type:"minecraft:item"}
data modify storage pogost:tmp gd.body[-1].item set from storage pogost:tmp gi[0]
data remove storage pogost:tmp gd.body[-1].item.Slot
data modify storage pogost:tmp nm set value {c:1}
data modify storage pogost:tmp nm.c set from storage pogost:tmp gi[0].count
data modify storage pogost:tmp nm.p set string storage pogost:tmp gi[0].id 10
function pogost:menu/item_name with storage pogost:tmp nm
data remove storage pogost:tmp gi[0]
function pogost:menu/item_next
