# От имени хитбокса, по которому кликнули: игра записала туда UUID игрока. Находит этого игрока рядом
tag @s add pg_gv_click
data modify storage pogost:tmp click set from entity @s interaction.player
data remove entity @s interaction
execute as @a[distance=..12] run function pogost:death/click_player
tag @s remove pg_gv_click
