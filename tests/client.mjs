// Минимальный клиент протокола Minecraft 26.3 (offline-режим) для тестов датапака
import net from 'node:net';
import { createHash } from 'node:crypto';

const PROTOCOL = 777;

const varint = (n) => {
  const out = [];
  n >>>= 0;
  do { out.push((n & 0x7f) | (n > 0x7f ? 0x80 : 0)); n >>>= 7; } while (n);
  return Buffer.from(out);
};
const string = (s) => { const b = Buffer.from(s); return Buffer.concat([varint(b.length), b]); };
const number = (method, size, v) => { const b = Buffer.alloc(size); b[method](v); return b; };
const float = (v) => number('writeFloatBE', 4, v);
const double = (v) => number('writeDoubleBE', 8, v);

class Reader {
  constructor(buf) { this.buf = buf; this.pos = 0; }
  take(n) { this.pos += n; return this.buf.subarray(this.pos - n, this.pos); }
  byte() { return this.take(1)[0]; }
  varint() { let r = 0, s = 0, b; do { b = this.byte(); r |= (b & 0x7f) << s; s += 7; } while (b & 0x80); return r; }
  string() { return this.take(this.varint()).toString(); }
  short() { return this.take(2).readUInt16BE(); }
  int() { return this.take(4).readInt32BE(); }
  float() { return this.take(4).readFloatBE(); }
  double() { return this.take(8).readDoubleBE(); }
  nbt(type = this.byte()) {
    switch (type) {
      case 0: return null;
      case 1: return this.byte();
      case 2: return this.short();
      case 3: return this.int();
      case 4: return this.take(8).readBigInt64BE();
      case 5: return this.float();
      case 6: return this.double();
      case 7: return this.take(this.int());
      case 8: return this.take(this.short()).toString();
      case 9: { const t = this.byte(); return Array.from({ length: this.int() }, () => this.nbt(t)); }
      case 10: { const o = {}; for (let t; (t = this.byte());) { const k = this.take(this.short()).toString(); o[k] = this.nbt(t); } return o; }
      case 11: return Array.from({ length: this.int() }, () => this.int());
      case 12: return Array.from({ length: this.int() }, () => this.nbt(4));
      default: throw new Error('NBT ' + type);
    }
  }
}

const text = (c) => {
  if (typeof c !== 'object') return String(c);
  if (Array.isArray(c)) return c.map(text).join('');
  // Элементы разнородного списка NBT обёрнуты в {"": значение}
  if ('' in c) return text(c['']);
  return (c.text ?? c.translate ?? '') + (c.with ? '(' + c.with.map(text).join(', ') + ')' : '') + (c.extra ?? []).map(text).join('');
};

export class Client {
  /** packets — отчёт packets.json генератора данных, entityTypes — реестр типов сущностей из registries.json */
  constructor(name, port, packets, entityTypes) {
    Object.assign(this, { name, port, packets });
    this.typeNames = Object.fromEntries(Object.entries(entityTypes).map(([k, v]) => [v.protocol_id, k.slice(10)]));
    this.names = {};
    for (const state of ['login', 'configuration', 'play']) {
      this.names[state] = Object.fromEntries(Object.entries(packets[state].clientbound).map(([k, v]) => [v.protocol_id, k.slice(10)]));
    }
    this.chat = [];
    this.dialogs = [];
    this.entities = new Map();
  }

  send(name, ...parts) {
    const body = Buffer.concat([varint(this.packets[this.state].serverbound['minecraft:' + name].protocol_id), ...parts]);
    this.socket.write(Buffer.concat([varint(body.length), body]));
  }

  join() {
    return new Promise((resolve, reject) => {
      this.state = 'handshake';
      this.health = undefined;
      this.entities.clear();
      let pending = Buffer.alloc(0);
      this.onJoined = resolve;
      this.onRefused = reject;
      this.socket = net.connect(this.port, '127.0.0.1', () => {
        this.send('intention', varint(PROTOCOL), string('localhost'), number('writeUInt16BE', 2, this.port), varint(2));
        this.state = 'login';
        const uuid = createHash('md5').update('OfflinePlayer:' + this.name).digest();
        this.send('hello', string(this.name), uuid);
      });
      this.closed = new Promise((r) => this.socket.on('close', r));
      this.socket.on('error', reject);
      this.socket.on('data', (data) => {
        pending = Buffer.concat([pending, data]);
        for (;;) {
          const r = new Reader(pending);
          let len;
          try { len = r.varint(); } catch { return; }
          if (Number.isNaN(len) || pending.length < r.pos + len) return;
          const packet = new Reader(r.take(len));
          pending = pending.subarray(r.pos);
          try { this.handle(this.names[this.state][packet.varint()], packet); } catch (e) { reject(e); this.error = e; }
        }
      });
    });
  }

  handle(name, p) {
    switch (this.state + ':' + name) {
      case 'login:login_finished': this.send('login_acknowledged'); this.state = 'configuration'; break;
      case 'configuration:select_known_packs': this.send('select_known_packs', p.buf.subarray(p.pos)); break;
      case 'configuration:finish_configuration': this.send('finish_configuration'); this.state = 'play'; break;
      case 'configuration:keep_alive':
      case 'play:keep_alive': this.send('keep_alive', p.take(8)); break;
      case 'configuration:ping':
      case 'play:ping': this.send('pong', p.take(4)); break;
      case 'play:login': this.entityId = p.int(); break;
      case 'play:player_position': {
        const id = p.varint();
        const [x, y, z] = [p.double(), p.double(), p.double()];
        p.take(24);
        const [yaw, pitch] = [p.float(), p.float()];
        this.send('accept_teleportation', varint(id), double(x), double(y), double(z), float(yaw), float(pitch));
        this.send('player_loaded');
        this.position = [x, y, z];
        this.onJoined();
        break;
      }
      // без подтверждения сервер перестаёт присылать чанки и сущности
      case 'play:chunk_batch_finished': this.send('chunk_batch_received', float(20)); break;
      case 'play:set_health': this.health = p.float(); break;
      case 'play:add_entity': {
        const id = p.varint(); p.take(16);
        this.entities.set(id, { type: this.typeNames[p.varint()], pos: [p.double(), p.double(), p.double()] });
        break;
      }
      case 'play:remove_entities': for (let n = p.varint(); n--;) this.entities.delete(p.varint()); break;
      // 0 — окно описано в самом пакете, иначе ссылка на реестр
      case 'play:show_dialog': if (p.varint() === 0) this.dialogs.push(p.nbt()); break;
      case 'play:open_screen': this.window = { id: p.varint(), type: p.varint(), title: text(p.nbt()) }; break;
      case 'play:container_set_content': { const id = p.varint(); if (this.window?.id === id) this.window.state = p.varint(); break; }
      case 'play:container_close': this.window = undefined; break;
      case 'play:system_chat': this.chat.push(text(p.nbt())); break;
      case 'login:login_disconnect':
      case 'configuration:disconnect':
      case 'play:disconnect': this.onRefused(new Error(this.name + ': сервер отключил клиента')); break;
    }
  }

  /** Сообщения чата, полученные с прошлого вызова */
  takeMessages() { return this.chat.splice(0); }
  respawn() { this.send('client_command', varint(0)); }
  command(c) { this.send('chat_command', string(c)); }
  sneak(on) { this.send('player_input', Buffer.from([on ? 0x20 : 0])); }
  /** Правый клик по ближайшей к игроку сущности этого типа */
  click(type, near = this.position) {
    const dist = (e) => Math.hypot(...e.pos.map((v, i) => v - near[i]));
    const [id] = [...this.entities].filter(([, e]) => e.type === type).sort((a, b) => dist(a[1]) - dist(b[1]))[0] ?? [];
    if (id === undefined) throw new Error(this.name + ' не видит ' + type);
    this.send('interact', varint(id), varint(0), Buffer.from([0]), Buffer.from([0]));
  }
  /** Shift + клик по слоту открытого окна */
  quickMove(slot) {
    this.send('container_click', varint(this.window.id), varint(this.window.state), number('writeInt16BE', 2, slot), Buffer.from([0]), varint(1), varint(0), Buffer.from([0]));
  }
  closeWindow() { this.send('container_close', varint(this.window.id)); this.window = undefined; }
  leave() { this.socket.end(); return this.closed; }
}

/** Весь текст окна dialog и команды его кнопок */
export const dialogText = (d) => text(d.title) + '\n' + (Array.isArray(d.body) ? d.body : [d.body]).map((b) => { const x = b?.[''] ?? b; return x?.contents ? text(x.contents) : x?.item ? `[${x.item.id}] ${text(x.description?.contents ?? '')}` : ''; }).join('\n');
export const dialogButtons = (d) => (d.actions ?? []).map((a) => { const x = a[''] ?? a; return [text(x.label), +/set (\d+)/.exec(x.action?.command)?.[1]]; });
