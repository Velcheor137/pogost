# /function pogost:menu — открыть меню. Из консоли: /execute as <игрок> run function pogost:menu
execute unless entity @s[type=minecraft:player] run return fail
execute at @s run function pogost:menu/open
