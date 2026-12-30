// Интеграционные тесты датапака «Погост» на настоящем сервере. Запуск описан в README.
import { spawn } from 'node:child_process';
import { cpSync, existsSync, mkdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { basename, join, resolve } from 'node:path';
import net from 'node:net';
import { Client, dialogButtons, dialogText } from './client.mjs';

const [serverDir, pack, java = 'java'] = process.argv.slice(2).map((a, i) => (i < 2 ? resolve(a) : a));
if (!pack) { console.error('node tests/run.mjs <папка сервера> <датапак: zip или папка> [java]'); process.exit(2); }
const PORT = 25599, RCON = 25598;
const report = (name) => JSON.parse(readFileSync(join(serverDir, 'reports', name)));
const packets = report('packets.json');
const entityTypes = report('registries.json')['minecraft:entity_type'].entries;
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

// ---------- сервер ----------
let server, rcon, log = '';
async function until(what, check, ms = 15000) {
  for (const end = Date.now() + ms; Date.now() < end; await sleep(25)) if (await check()) return;
  throw new Error('Не дождались: ' + (typeof what === 'function' ? what() : what));
}
async function start() {
  let out = '';
  server = spawn(java, ['-Xmx2G', '-jar', 'server.jar', 'nogui'], { cwd: serverDir });
  const read = (d) => { out += d; log += d; };
  server.stdout.on('data', read);
  server.stderr.on('data', read);
  server.done = new Promise((r) => server.on('exit', r));
  await until('запуск сервера', () => { if (server.exitCode !== null) throw new Error(out); return /RCON running/.test(out); }, 180000);
  rcon = net.connect(RCON, '127.0.0.1');
  rcon.on('error', () => {});
  await rconSend(3, 'test');
}
const rconSend = (type, body) => new Promise((res, rej) => {
  const b = Buffer.from(body), p = Buffer.alloc(14 + b.length);
  p.writeInt32LE(10 + b.length, 0); p.writeInt32LE(1, 4); p.writeInt32LE(type, 8); b.copy(p, 12);
  const timer = setTimeout(() => rej(new Error('RCON не ответил: ' + body)), 60000);
  let got = Buffer.alloc(0);
  const onData = (d) => {
    got = Buffer.concat([got, d]);
    if (got.length < 4 || got.length < 4 + got.readInt32LE(0)) return;
    clearTimeout(timer); rcon.off('data', onData); res(got.subarray(12, 2 + got.readInt32LE(0)).toString());
  };
  rcon.on('data', onData); rcon.write(p);
});
const cmd = (c) => rconSend(2, c);
async function stop() { await cmd('stop').catch(() => {}); await server.done; }

// ---------- помощники ----------
const score = async (who, objective) => { const m = /has (-?\d+) \[/.exec(await cmd(`scoreboard players get ${who} ${objective}`)); return m && +m[1]; };
const tick = () => sleep(400);
const graves = async () => { const m = /found (\d+)|count: (\d+)/i.exec(await cmd('execute if data storage pogost:graves ids[]')); return m ? +(m[1] ?? m[2]) : 0; };
const count = async (selector) => { const m = /count: (\d+)/i.exec(await cmd(`execute if entity ${selector}`)); return m ? +m[1] : 0; };
/** Сколько таких предметов у игрока */
const has = async (who, item) => { const m = /Found (\d+)/.exec(await cmd(`clear ${who} ${item} 0`)); return m ? +m[1] : 0; };
const inSlot = async (who, slot, item) => /passed/i.test(await cmd(`execute if items entity ${who} ${slot} ${item}`));
/** Сколько таких предметов лежит на земле */
const onGround = async (item) => {
  let sum = 0;
  for (const m of (await cmd(`execute as @e[type=item] if items entity @s contents ${item} run data get entity @s Item.count`)).matchAll(/data: (\d+)/g)) sum += +m[1];
  return sum;
};
const orbs = async () => { let sum = 0; for (const m of (await cmd('execute as @e[type=experience_orb] run data get entity @s Value')).matchAll(/data: (\d+)s/g)) sum += +m[1]; return sum; };
const stored = async (path) => (await cmd(`data get storage pogost:graves ${path}`));
const lastId = () => score('#counter', 'pg_grave_id');
const ACT = 1000000;
/** Нажать кнопку меню; возвращает открывшееся окно */
async function trigger(c, value) { c.dialogs.length = 0; await tick(); c.command('trigger pogost set ' + value); await tick(); return c.dialogs.at(-1); }
/** В два шага: сервер присылает сущности после загрузки чанков, только когда игрок переходит в соседнюю секцию */
async function tp(c, x, y = -60, z = 0) { for (const dz of [20, 0]) { await cmd(`tp ${c.name} ${x} ${y} ${z + dz}`); await tick(); await tick(); } }
async function clean(...cs) {
  for (const c of cs) { await cmd('clear ' + c.name); await cmd(`xp set ${c.name} 0 levels`); await cmd(`xp set ${c.name} 0 points`); c.takeMessages(); c.dialogs.length = 0; }
  await cmd('kill @e[type=item]'); await cmd('kill @e[type=experience_orb]');
}
/** Смерть и возрождение; игрок возвращается к своей могиле */
async function die(c, x, z = 0) {
  await tp(c, x, -60, z);
  c.health = undefined;
  await cmd('kill ' + c.name);
  await until('смерть ' + c.name, () => c.health === 0);
  await tick();
  c.respawn();
  await until('возрождение ' + c.name, () => c.health > 0);
  await tp(c, x + 2, -60, z);
  return lastId();
}
async function click(c, sneak = false) {
  if (sneak) { c.sneak(true); await tick(); }
  c.dialogs.length = 0;
  c.click('interaction'); await tick();
  if (sneak) { c.sneak(false); await tick(); }
  return c.dialogs.at(-1);
}
const labels = (d) => dialogButtons(d).map(([l]) => l);

// ---------- проверки ----------
let passed = 0, failed = 0;
function eq(what, actual, expected) {
  const ok = JSON.stringify(actual) === JSON.stringify(expected);
  ok ? passed++ : failed++;
  console.log(`  ${ok ? 'ok  ' : 'FAIL'} ${what}` + (ok ? '' : `: получено ${JSON.stringify(actual)}, ожидалось ${JSON.stringify(expected)}`));
}
const has_ = (what, string, part) => eq(what, String(string).includes(part) || String(string), true);
async function test(name, body) {
  console.log(name);
  try { await body(); } catch (e) { failed++; console.log('  FAIL ' + e.stack); }
}

// ---------- подготовка ----------
if (!existsSync(join(serverDir, 'eula.txt'))) { console.error('Примите EULA: создайте eula.txt с eula=true'); process.exit(2); }
rmSync(join(serverDir, 'world'), { recursive: true, force: true });
const packDir = join(serverDir, 'world', 'datapacks');
mkdirSync(packDir, { recursive: true });
if (pack.endsWith('.zip')) cpSync(pack, join(packDir, basename(pack)));
else for (const f of ['pack.mcmeta', 'data']) cpSync(join(pack, f), join(packDir, 'pogost', f), { recursive: true });
writeFileSync(join(serverDir, 'server.properties'), `online-mode=false
server-port=${PORT}
server-ip=127.0.0.1
enable-rcon=true
rcon.port=${RCON}
rcon.password=test
network-compression-threshold=-1
level-type=minecraft\\:flat
white-list=false
enforce-whitelist=false
spawn-protection=0
allow-flight=true
view-distance=4
simulation-distance=4
pause-when-empty-seconds=0
max-tick-time=-1
`);
const A = new Client('Alpha', PORT, packets, entityTypes);
const B = new Client('Bravo', PORT, packets, entityTypes);

try {
  await start();
  await cmd('gamerule spawn_mobs false');
  await A.join(); await B.join(); await sleep(1300);
  await tp(B, 500);

  await test('Загрузка', async () => {
    eq('ошибок загрузки нет', log.split('\n').filter((l) => /pogost/.test(l) && /ERROR|WARN|fail|couldn't/i.test(l)), []);
    has_('приветствие на русском', A.takeMessages().join('\n'), 'Могилы включены');
    has_('главное меню', dialogText(await trigger(A, 1)), 'Могилы: включены');
  });

  await test('Смерть и возврат вещей на свои места', async () => {
    await clean(A);
    await cmd('item replace entity Alpha container.0 with diamond_sword');
    await cmd('item replace entity Alpha container.20 with dirt 33');
    await cmd('item replace entity Alpha container.35 with bread 5');
    await cmd('item replace entity Alpha armor.head with iron_helmet');
    await cmd('item replace entity Alpha armor.feet with iron_boots');
    await cmd('item replace entity Alpha weapon.offhand with shield');
    await cmd('xp set Alpha 7 levels');
    const id = await die(A, 0);
    const chat = A.takeMessages().join('\n');
    has_('сообщение с координатами', chat, 'Вещи ждут в могиле №1: 0 -60 0, ');
    eq('могила одна', await graves(), 1);
    has_('ник сохранён', await stored(`ids[{id:${id}}].name`), '"Alpha"');
    has_('табличка', await cmd('data get entity @e[type=text_display,limit=1] text'), 'Стопок: ');
    eq('вещей у игрока нет, есть компас', [await has('Alpha', 'dirt'), await has('Alpha', 'compass')], [0, 1]);
    await click(A);
    eq('слоты прежние', [await inSlot('Alpha', 'container.0', 'diamond_sword'), await inSlot('Alpha', 'container.20', 'dirt'), await inSlot('Alpha', 'container.35', 'bread'),
      await inSlot('Alpha', 'armor.head', 'iron_helmet'), await inSlot('Alpha', 'armor.feet', 'iron_boots'), await inSlot('Alpha', 'weapon.offhand', 'shield')], Array(6).fill(true));
    eq('количество', [await has('Alpha', 'dirt'), await has('Alpha', 'bread'), await has('Alpha', 'compass')], [33, 5, 0]);
    has_('опыт вернулся', await cmd('xp query Alpha levels'), '7');
    eq('могила исчезла', [await graves(), await count('@e[tag=pg_gv]'), await count('@e[type=chest_minecart]')], [0, 0, 0]);
  });

  await test('Занятые слоты: вещи идут в свободные', async () => {
    await clean(A);
    await cmd('item replace entity Alpha container.0 with diamond_sword');
    await cmd('item replace entity Alpha container.9 with emerald 10');
    await cmd('item replace entity Alpha armor.chest with diamond_chestplate');
    await die(A, 20);
    await cmd('clear Alpha');
    await cmd('item replace entity Alpha container.0 with stone 1');
    await cmd('item replace entity Alpha container.9 with stone 2');
    await cmd('item replace entity Alpha armor.chest with leather_chestplate');
    await click(A);
    eq('всё у игрока', [await has('Alpha', 'diamond_sword'), await has('Alpha', 'emerald'), await has('Alpha', 'diamond_chestplate'), await has('Alpha', 'stone')], [1, 10, 1, 3]);
    eq('надетая броня не тронута', await inSlot('Alpha', 'armor.chest', 'leather_chestplate'), true);
    eq('могила исчезла', await graves(), 0);
  });

  await test('Полный инвентарь: остаток ждёт в могиле', async () => {
    await clean(A);
    for (let i = 0; i < 4; i++) await cmd(`item replace entity Alpha container.${i} with diamond ${i + 1}`);
    await die(A, 40);
    await cmd('clear Alpha');
    for (let i = 0; i < 35; i++) await cmd(`item replace entity Alpha container.${i} with stone 1`);
    A.takeMessages();
    await click(A);
    has_('сообщение', A.takeMessages().join('\n'), 'осталось стопок: 3');
    eq('вошла одна стопка', await has('Alpha', 'diamond'), 1);
    eq('ничего не выпало', await count('@e[type=item]'), 0);
    await cmd('clear Alpha stone'); await click(A);
    eq('второй клик отдаёт остальное', [await has('Alpha', 'diamond'), await graves()], [10, 0]);
  });

  let id;
  await test('Окно могилы', async () => {
    await clean(A);
    await cmd('item replace entity Alpha container.0 with diamond 3');
    await cmd('item replace entity Alpha container.5 with wheat 4');
    await cmd('item replace entity Alpha container.6 with written_book[written_book_content={title:"Кавычки \\" и \\\\",author:"x",pages:["стр\\nока"]}]');
    await cmd('item replace entity Alpha container.7 with potion[potion_contents={potion:"minecraft:healing"},custom_name="Зелье"]');
    await cmd('item replace entity Alpha armor.legs with golden_leggings');
    id = await die(A, 60);
    const d = await click(A, true);
    const t = dialogText(d);
    has_('заголовок', t, '· Alpha');
    has_('предмет', t, '[minecraft:diamond] item.minecraft.diamondblock.minecraft.diamond × 3');
    has_('без двойного названия', t, '[minecraft:wheat] item.minecraft.wheat × 4');
    has_('книга с кавычками', t, '[minecraft:written_book]');
    eq('кнопки владельца рядом', labels(d), ['Забрать всё', 'Открыть как сундук', 'Выбросить всё на землю', 'Дать компас']);
    await tp(A, 90);
    eq('кнопки издалека', labels(await trigger(A, ACT + id)), ['Дать компас']);
    await trigger(A, 2 * ACT + id);
    eq('издалека забрать нельзя', await graves(), 1);
    const list = await trigger(A, 3);
    eq('список моих могил', dialogButtons(list).map(([, v]) => v), [ACT + id]);
    await tp(A, 62);
  });

  await test('Чужая могила', async () => {
    await tp(B, 62, -60, 1); B.takeMessages();
    await click(B);
    has_('клик', B.takeMessages().join('\n'), 'Это чужая могила');
    eq('Shift + клик окна не даёт', await click(B, true), undefined);
    for (const act of [1, 2, 3, 4, 5, 6, 9]) await trigger(B, act * ACT + id);
    for (const v of [7, 8, 10, 22]) await trigger(B, v);
    eq('могила на месте, ничего не выпало', [await graves(), await count('@e[type=item]'), await has('Bravo', '*')], [1, 0, 0]);
    eq('настройки не изменились', await score('#cfg_fx', 'pg_admin'), 1);
    A.takeMessages();
    await trigger(A, 3 * ACT + id);
    has_('рядом посторонний: сундук не открывается', A.takeMessages().join('\n'), 'Рядом другой игрок');
    eq('сундуков нет', await count('@e[type=chest_minecart]'), 0);
    await tp(B, 500);
  });

  await test('Могила как сундук', async () => {
    await cmd('clear Alpha');
    await trigger(A, 3 * ACT + id);
    eq('два сундука', await count('@e[type=chest_minecart,tag=pg_chest]'), 2);
    A.click('chest_minecart', [60.5, -60, 0.5]); await tick();
    eq('окно нижнего сундука', A.window?.title, 'Могила: инвентарь');
    A.quickMove(0); await tick();
    eq('алмазы взяты', await has('Alpha', 'diamond'), 3);
    has_('из записи они исчезли', await cmd(`execute unless data storage pogost:graves ids[{id:${id}}].a[{id:"minecraft:diamond"}]`), 'passed');
    A.closeWindow(); await tick();
    // верхний сундук: положить алмазы — попадут в первый свободный слот списка b
    A.click('chest_minecart', [60.5, -59.3, 0.5]); await tick();
    eq('окно верхнего сундука', A.window?.title, 'Могила: броня и остальное');
    await cmd('clear Alpha'); await cmd('item replace entity Alpha container.9 with cobblestone 7'); await tick();
    for (let i = 0; i < 10; i++) { await cmd(`item replace entity @e[type=chest_minecart,tag=pg_chest_b] container.${i} with cobblestone 1`); }
    A.quickMove(27); await tick();
    has_('изменение замечено', await stored(`ids[{id:${id}}].raw`), '1b');
    await tp(A, 70);
    eq('отошёл — закрылась', [await count('@e[type=chest_minecart,tag=pg_chest]'), await count('@e[tag=pg_open]'), await graves()], [0, 0, 1]);
    eq('ничего не выпало', await count('@e[type=item]'), 0);
    await tp(A, 62); await click(A);
    eq('булыжник не надет вместо ботинок', await inSlot('Alpha', 'armor.feet', '*'), false);
    eq('всё забрано', [await has('Alpha', 'cobblestone'), await has('Alpha', 'wheat'), await has('Alpha', 'golden_leggings'), await graves()], [17, 4, 1, 0]);
  });

  await test('Сундук: посторонний, выход, опустошение', async () => {
    await clean(A);
    await cmd('item replace entity Alpha container.3 with gold_ingot 9'); await cmd('xp set Alpha 20 levels');
    id = await die(A, 80);
    await cmd('clear Alpha');
    await trigger(A, 3 * ACT + id);
    A.click('chest_minecart', [80.5, -60, 0.5]); await tick();
    await tp(B, 84);
    eq('посторонний подошёл — закрылась', [await count('@e[type=chest_minecart,tag=pg_chest]'), await graves()], [0, 1]);
    await tp(B, 500);
    A.window = undefined;
    await trigger(A, 3 * ACT + id);
    await A.leave(); await sleep(1000);
    eq('владелец вышел — закрылась, вещи целы', [await count('@e[type=chest_minecart,tag=pg_chest]'), await graves()], [0, 1]);
    await A.join(); await sleep(1000); await tp(A, 82);
    await trigger(A, 3 * ACT + id);
    A.click('chest_minecart', [80.5, -60, 0.5]); await tick();
    A.quickMove(3); await tick();
    eq('золото у игрока, могила ещё открыта', [await has('Alpha', 'gold_ingot'), await graves()], [9, 1]);
    await trigger(A, 31);
    eq('пустая могила исчезла', [await graves(), await count('@e[tag=pg_gv]')], [0, 0]);
    await sleep(3000);
    const lvl = +/(\d+) exp/.exec(await cmd('xp query Alpha levels'))?.[1];
    eq('опыт выпал сферами', lvl >= 19 || (await orbs()) > 0, true);
  });

  await test('Выбросить всё на землю', async () => {
    await clean(A);
    await cmd('item replace entity Alpha container.0 with diamond 3');
    await cmd('item replace entity Alpha container.30 with apple 6');
    id = await die(A, 100);
    await tp(A, 105);
    await trigger(A, 4 * ACT + id);
    eq('вещи на земле, могилы нет', [await onGround('diamond'), await onGround('apple'), await graves()], [3, 6, 0]);
  });

  await test('Админ: список и удаление далёкой могилы', async () => {
    await cmd('execute as Bravo run function pogost:admin/claim');
    await clean(A, B);
    await cmd('item replace entity Alpha container.0 with emerald 12'); await cmd('xp set Alpha 30 levels');
    id = await die(A, 1000);
    await tp(A, 0); await sleep(4000);
    has_('чанк выгружен', await cmd('execute positioned 1000 -60 0 if loaded ~ ~ ~'), 'failed');
    const list = await trigger(B, 7);
    eq('строка и кнопка удаления', dialogButtons(list).map(([, v]) => v), [ACT + id, 9 * ACT + id]);
    has_('ник и место', labels(list)[0], 'Alpha 1000 -60 0');
    const d = await trigger(B, ACT + id);
    has_('видно содержимое', dialogText(d), '[minecraft:emerald]');
    eq('кнопки', labels(d), ['Дать компас', '✖ Удалить могилу']);
    await trigger(B, 9 * ACT + id);
    await until('удаление', async () => await graves() === 0);
    has_('принудительной загрузки не осталось', await cmd('forceload query'), 'No force loaded chunks');
    await tp(B, 1003);
    eq('вещи на месте могилы, надгробия нет', [await onGround('emerald'), await count('@e[tag=pg_gv]')], [12, 0]);
  });

  await test('Админ: опыт, чужая могила вблизи, удаление ближайшей и всех', async () => {
    for (const [lvl, points] of [[16, 352], [17, 394], [30, 1395], [32, 1628], [50, 5345]]) {
      await clean(A, B); await tp(B, 500);
      await cmd(`xp set Alpha ${lvl} levels`);
      id = await die(A, 120); await tp(A, 160);
      await cmd(`execute in overworld positioned 120.5 -60 0.5 run function pogost:death/drop {id:${id}}`);
      eq(`уровень ${lvl} = ${points} очков`, await orbs(), points);
    }
    await clean(A, B);
    await cmd('item replace entity Alpha container.0 with coal 5');
    id = await die(A, 200); await tp(A, 260); await tp(B, 202);
    const d = await click(B);
    eq('админ видит окно по обычному клику', labels(d), ['Открыть как сундук', 'Дать компас', '✖ Удалить могилу']);
    await trigger(B, 3 * ACT + id);
    eq('админ открывает чужую могилу', await count('@e[type=chest_minecart,tag=pg_chest]'), 2);
    await trigger(B, 8);
    eq('удаление ближайшей, даже открытой', [await graves(), await onGround('coal'), await count('@e[tag=pg_chest]')], [0, 5, 0]);
    await clean(A, B);
    for (const x of [300, 330, 2000]) { await cmd('item replace entity Alpha container.0 with coal 5'); await die(A, x); }
    await tp(A, 0);
    has_('вопрос перед удалением всех', (await trigger(B, 9))?.type, 'confirmation');
    eq('без подтверждения ничего не удалено', await graves(), 3);
    await trigger(B, 10);
    await until('удаление всех', async () => await graves() === 0);
  });

  await test('Списки длиннее 10', async () => {
    await clean(A); await tp(A, 0);
    await cmd('data modify storage pogost:test r set value {name:"Alpha",a:[],b:[],lvl:1,xp:0,seq:1,cp:{x:1,y:2,z:3,seq:1,dim:"minecraft:the_nether"}}');
    const pid = await score('Alpha', 'pg_player_id');
    for (let i = 0; i < 23; i++) {
      await cmd('data modify storage pogost:graves ids append from storage pogost:test r');
      await cmd(`data modify storage pogost:graves ids[-1] merge value {id:${900000 + i},owner:${pid}}`);
    }
    const seen = []; let d = await trigger(A, 3), pages = 1;
    for (;;) {
      const b = dialogButtons(d), more = b.find(([l]) => l.startsWith('Показать старше'));
      seen.push(...b.filter((x) => x !== more).map(([, v]) => v - ACT - 900000));
      if (!more || pages > 5) break;
      d = await trigger(A, more[1]); pages++;
    }
    eq('три страницы, новые сверху, без пропусков', [pages, seen], [3, [...Array(23).keys()].reverse()]);
    has_('Незер по-русски', labels(d)[0], 'Незер');
    await cmd('data remove storage pogost:graves ids[]');
    eq('пустой список', dialogText(await trigger(A, 3)).includes('Здесь могил нет'), true);
  });

  await test('Настройки', async () => {
    has_('личные', dialogText(await trigger(A, 5)), 'Мои настройки');
    await trigger(A, 12);
    eq('компас выключен', await score('Alpha', 'pg_p_cmp'), 0);
    await trigger(A, 12);
    has_('управление у обычного игрока', dialogText(await trigger(A, 6)), 'только для администраторов');
    has_('управление у админа', labels(await trigger(B, 6)).join('|'), 'Все могилы (0)');
    for (const [v, name, was] of [[21, '#cfg_track', 2], [22, '#cfg_fx', 1], [23, '#cfg_xp', 1], [24, '#cfg_swlock', 0]]) {
      await trigger(B, v); eq(name + ' изменилась', await score(name, 'pg_admin') !== was, true);
    }
    await trigger(A, 2);
    eq('переключать могут только админы', await score('#grave_enabled', 'pg_admin'), 1);
    await trigger(B, 2);
    has_('могилы выключены', dialogText(B.dialogs.at(-1)), 'Могилы: выключены');
    await clean(A);
    await cmd('item replace entity Alpha container.0 with clay_ball 5'); await die(A, 400);
    eq('без могил вещи выпадают как обычно', [await graves(), await onGround('clay_ball')], [0, 5]);
    for (const v of [2, 21, 21, 21, 22, 23, 24]) await trigger(B, v);
  });

  await test('Мгновенное возрождение и пустой инвентарь', async () => {
    await clean(A);
    await cmd('gamerule immediate_respawn true');
    await cmd('item replace entity Alpha container.0 with coal 5');
    await tp(A, 420); await sleep(600);
    await cmd('kill Alpha'); await tick(); A.respawn(); await sleep(1500);
    has_('могила на месте смерти', await stored('ids[-1].cp.x'), '420');
    await tp(A, 422); await click(A);
    eq('забрано', [await has('Alpha', 'coal'), await graves()], [5, 0]);
    await cmd('gamerule immediate_respawn false');
    await clean(A); await die(A, 440);
    eq('нечего хранить — нет могилы', await graves(), 0);
  });

  await test('Перезапуск сервера', async () => {
    await clean(A);
    await cmd('item replace entity Alpha container.0 with netherite_ingot 2');
    id = await die(A, 460); await cmd('clear Alpha');
    await trigger(A, 3 * ACT + id);
    await stop(); await start();
    await A.join(); await sleep(1500); await tp(A, 470); await tp(A, 462);
    eq('открытая могила закрылась', [await count('@e[tag=pg_chest]'), await graves()], [0, 1]);
    await click(A);
    eq('вещи целы', [await has('Alpha', 'netherite_ingot'), await graves()], [2, 0]);
    await cmd('reload'); await sleep(2000);
    has_('меню работает после /reload', dialogText(await trigger(A, 1)), 'Погост');
  });
} catch (e) { failed++; console.log('FAIL ' + e.stack); }
finally { await stop().catch(() => server?.kill()); }
console.log(`\nПройдено: ${passed}, провалено: ${failed}`);
process.exit(failed ? 1 : 0);
