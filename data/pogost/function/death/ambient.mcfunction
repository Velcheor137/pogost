# У модели надгробия, раз в секунду: души, иногда синее пламя и шёпот. Видят только игроки с включёнными эффектами
particle minecraft:soul ~ ~1.1 ~ 0.2 0.3 0.2 0.005 1 normal @a[distance=..24,scores={pg_p_fx=1}]
execute store result score #r pg_data run random value 0..5
execute if score #r pg_data matches 0 run particle minecraft:soul_fire_flame ~ ~1.5 ~ 0.1 0.1 0.1 0.01 2 normal @a[distance=..24,scores={pg_p_fx=1}]
execute if score #r pg_data matches 1 run playsound minecraft:particle.soul_escape ambient @a[distance=..16,scores={pg_p_fx=1}] ~ ~ ~ 0.4 0.6
