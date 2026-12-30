# Макрос (pid). Измерение неизвестно — death/place_at поставит могилу рядом с игроком
$execute unless data storage pogost:track other.p$(pid) run return 0
$data modify storage pogost:tmp pl.dim set from storage pogost:track other.p$(pid)
function pogost:track/place_in with storage pogost:tmp pl
