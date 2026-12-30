# #lvl уровней и #xp очков → сферы опыта. Очки за уровни по формулам игры, не больше 400 уровней (дальше переполнение и сотни сфер)
execute if score #lvl pg_data matches 401.. run scoreboard players set #lvl pg_data 400
scoreboard players operation #q pg_data = #lvl pg_data
scoreboard players operation #q pg_data *= #lvl pg_data
# до 16: l² + 6l
scoreboard players set #k2 pg_data 2
scoreboard players set #k5 pg_data 5
scoreboard players set #k9 pg_data 9
scoreboard players set #kl pg_data 12
execute if score #lvl pg_data matches 17..31 run scoreboard players set #kl pg_data -81
execute if score #lvl pg_data matches 32.. run scoreboard players set #kl pg_data -325
# всё удвоено, чтобы считать в целых: 2l² + 12l; 5l² - 81l + 720; 9l² - 325l + 4440
execute if score #lvl pg_data matches ..16 run scoreboard players operation #q pg_data *= #k2 pg_data
execute if score #lvl pg_data matches 17..31 run scoreboard players operation #q pg_data *= #k5 pg_data
execute if score #lvl pg_data matches 32.. run scoreboard players operation #q pg_data *= #k9 pg_data
scoreboard players operation #lvl2 pg_data = #lvl pg_data
scoreboard players operation #lvl2 pg_data *= #kl pg_data
scoreboard players operation #q pg_data += #lvl2 pg_data
execute if score #lvl pg_data matches 17..31 run scoreboard players add #q pg_data 720
execute if score #lvl pg_data matches 32.. run scoreboard players add #q pg_data 4440
scoreboard players operation #q pg_data /= #k2 pg_data
scoreboard players operation #xp pg_data += #q pg_data
function pogost:death/xp_orb
