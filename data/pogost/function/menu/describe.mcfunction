# gr (запись могилы) → gl: поля для окон; v1..v9 — значения триггера для кнопок
data modify storage pogost:tmp gl set value {name:"?",x:"?",y:"?",z:"?",dimname:"?",lvl:0}
data modify storage pogost:tmp gl.id set from storage pogost:tmp gr.id
data modify storage pogost:tmp gl.seq set from storage pogost:tmp gr.seq
data modify storage pogost:tmp gl.name set from storage pogost:tmp gr.name
data modify storage pogost:tmp gl.lvl set from storage pogost:tmp gr.lvl
data modify storage pogost:tmp gl.x set from storage pogost:tmp gr.cp.x
data modify storage pogost:tmp gl.y set from storage pogost:tmp gr.cp.y
data modify storage pogost:tmp gl.z set from storage pogost:tmp gr.cp.z
data modify storage pogost:tmp dm set from storage pogost:tmp gr.cp.dim
function pogost:death/dimname
data modify storage pogost:tmp gl.dimname set from storage pogost:tmp dn
execute store result score #na pg_data run data get storage pogost:tmp gr.a
execute store result score #nb pg_data run data get storage pogost:tmp gr.b
execute store result storage pogost:tmp gl.n int 1 run scoreboard players operation #na pg_data += #nb pg_data
execute store result score #v pg_data run data get storage pogost:tmp gr.id
execute store result storage pogost:tmp gl.v1 int 1 run scoreboard players add #v pg_data 1000000
execute store result storage pogost:tmp gl.v2 int 1 run scoreboard players add #v pg_data 1000000
execute store result storage pogost:tmp gl.v3 int 1 run scoreboard players add #v pg_data 1000000
execute store result storage pogost:tmp gl.v4 int 1 run scoreboard players add #v pg_data 1000000
execute store result storage pogost:tmp gl.v5 int 1 run scoreboard players add #v pg_data 1000000
execute store result storage pogost:tmp gl.v6 int 1 run scoreboard players add #v pg_data 1000000
execute store result storage pogost:tmp gl.v7 int 1 run scoreboard players add #v pg_data 1000000
execute store result storage pogost:tmp gl.v8 int 1 run scoreboard players add #v pg_data 1000000
execute store result storage pogost:tmp gl.v9 int 1 run scoreboard players add #v pg_data 1000000
