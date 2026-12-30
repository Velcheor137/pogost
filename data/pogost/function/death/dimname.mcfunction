# Название измерения: pogost:tmp dm (id) → dn (текст)
data modify storage pogost:tmp dn set from storage pogost:tmp dm
execute if data storage pogost:tmp {dm:"minecraft:overworld"} run data modify storage pogost:tmp dn set value "Верхний мир"
execute if data storage pogost:tmp {dm:"minecraft:the_nether"} run data modify storage pogost:tmp dn set value "Незер"
execute if data storage pogost:tmp {dm:"minecraft:the_end"} run data modify storage pogost:tmp dn set value "Энд"
