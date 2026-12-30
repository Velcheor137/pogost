# Макрос (id), от имени и на месте игрока: вернуть всё содержимое могилы.
# Предмет идёт в свой прежний слот; если слот занят — в любой свободный. Чему места нет, остаётся в могиле
$data modify storage pogost:tmp t set value {id:$(id)}
$execute unless data storage pogost:graves ids[{id:$(id)}] run return run function pogost:death/orphan with storage pogost:tmp t
$execute if data storage pogost:graves ids[{id:$(id),open:1b}] run return run tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Могила открыта как сундук. Подойдите к ней и закройте.","color":"#FFD166"}]

# компас убирается первым, чтобы не занимал слот
$clear @s minecraft:compass[minecraft:custom_data~{pg_grave:$(id)}]

$data modify storage pogost:tmp t.xp set from storage pogost:graves ids[{id:$(id)}].xp
$data modify storage pogost:tmp t.lvl set from storage pogost:graves ids[{id:$(id)}].lvl
function pogost:death/give_xp with storage pogost:tmp t
$data modify storage pogost:graves ids[{id:$(id)}].xp set value 0
$data modify storage pogost:graves ids[{id:$(id)}].lvl set value 0

summon minecraft:chest_minecart ~ ~ ~ {Tags:["pg_tmp_a"],Items:[],NoGravity:1b,Silent:1b,Invulnerable:1b}
summon minecraft:chest_minecart ~ ~ ~ {Tags:["pg_tmp_b"],Items:[],NoGravity:1b,Silent:1b,Invulnerable:1b}
$data modify entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] Items set from storage pogost:graves ids[{id:$(id)}].a
$data modify entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] Items set from storage pogost:graves ids[{id:$(id)}].b

# raw = содержимое верхнего сундука меняли вручную: слоты брони могут содержать что угодно, надевать нельзя
scoreboard players set #raw pg_data 0
$execute store result score #raw pg_data run data get storage pogost:graves ids[{id:$(id)}].raw
scoreboard players set #moved pg_data 0
function pogost:death/restore_a
function pogost:death/restore_b
function pogost:death/restore_rest

# остаток возвращается в запись могилы
$data modify storage pogost:graves ids[{id:$(id)}].a set value []
$data modify storage pogost:graves ids[{id:$(id)}].b set value []
$data modify storage pogost:graves ids[{id:$(id)}].a set from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] Items
$data modify storage pogost:graves ids[{id:$(id)}].b set from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] Items
function pogost:death/discard_tmp

scoreboard players set #la pg_data 0
scoreboard players set #lb pg_data 0
$execute store result score #la pg_data run data get storage pogost:graves ids[{id:$(id)}].a
$execute store result score #lb pg_data run data get storage pogost:graves ids[{id:$(id)}].b
execute store result storage pogost:tmp t.left int 1 run scoreboard players operation #la pg_data += #lb pg_data
execute if score #la pg_data matches 0 run return run function pogost:death/finish with storage pogost:tmp t
function pogost:death/partial with storage pogost:tmp t
