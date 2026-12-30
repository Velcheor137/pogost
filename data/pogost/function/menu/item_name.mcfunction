# Макрос (p c). Название берётся из языка клиента: у предмета есть либо ключ item, либо ключ block
$data modify storage pogost:tmp gd.body[-1].description set value {width:260,contents:[{translate:"item.minecraft.$(p)",fallback:"",color:"white"},{translate:"block.minecraft.$(p)",fallback:"",color:"white"},{text:" × $(c)",color:"#8D99AE"}]}
# у этих предметов есть оба ключа, название вышло бы дважды
execute if data storage pogost:tmp nm{p:"brewing_stand"} run data remove storage pogost:tmp gd.body[-1].description.contents[1]
execute if data storage pogost:tmp nm{p:"cauldron"} run data remove storage pogost:tmp gd.body[-1].description.contents[1]
execute if data storage pogost:tmp nm{p:"flower_pot"} run data remove storage pogost:tmp gd.body[-1].description.contents[1]
execute if data storage pogost:tmp nm{p:"nether_wart"} run data remove storage pogost:tmp gd.body[-1].description.contents[1]
execute if data storage pogost:tmp nm{p:"pitcher_plant"} run data remove storage pogost:tmp gd.body[-1].description.contents[1]
execute if data storage pogost:tmp nm{p:"resin_clump"} run data remove storage pogost:tmp gd.body[-1].description.contents[1]
execute if data storage pogost:tmp nm{p:"straw_bed"} run data remove storage pogost:tmp gd.body[-1].description.contents[1]
execute if data storage pogost:tmp nm{p:"wheat"} run data remove storage pogost:tmp gd.body[-1].description.contents[1]
