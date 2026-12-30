# UUID совпал, если "set from" ничего не изменил (0)
data modify storage pogost:tmp cmp set from storage pogost:tmp click
execute store success score #diff pg_data run data modify storage pogost:tmp cmp set from entity @s UUID
execute if score #diff pg_data matches 0 run function pogost:death/click_open
