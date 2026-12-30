# Макрос (id x y z dim seq)
$give @s minecraft:compass[minecraft:lodestone_tracker={target:{pos:[$(x),$(y),$(z)],dimension:"$(dim)"},tracked:false},minecraft:custom_data={pg_grave:$(id)},minecraft:custom_name={"text":"Компас к могиле №$(seq)","italic":false,"color":"#9B7CFF"},minecraft:lore=[{"text":"Правый клик по могиле — забрать вещи","italic":false,"color":"#8D99AE"}]]
execute at @s run playsound minecraft:entity.item.pickup master @s
