import fs from "node:fs";
import path from "node:path";
import { MIGRATION_COLUMNS, SCHEMA_SQL } from "./schema";

export interface SqliteStatement {
  run(...params: unknown[]): { changes: number | bigint; lastInsertRowid: number | bigint };
  get(...params: unknown[]): Record<string, unknown> | undefined;
  all(...params: unknown[]): Array<Record<string, unknown>>;
}

export interface SqliteDatabase {
  exec(sql: string): void;
  prepare(sql: string): SqliteStatement;
  close(): void;
}

interface NodeSqliteModule {
  DatabaseSync: new (location: string) => SqliteDatabase;
}

function loadNodeSqlite(): NodeSqliteModule {
  const proc = process as unknown as {
    getBuiltinModule?: (name: string) => unknown;
  };
  if (typeof proc.getBuiltinModule === "function") {
    const mod = proc.getBuiltinModule("node:sqlite") as NodeSqliteModule | undefined;
    if (mod?.DatabaseSync) return mod;
  }
  throw new Error(
    "Node.js built-in module 'node:sqlite' is required (Node.js >= 22.13)."
  );
}

export function getDefaultDatabasePath(): string {
  if (process.env.DATABASE_PATH) {
    return path.resolve(process.env.DATABASE_PATH);
  }
  const bundled = path.join(process.cwd(), "data", "casnmap.db");
  // Vercel: filesystem read-only kecuali /tmp, jadi salin DB hasil build ke sana.
  if (process.env.VERCEL) {
    const tmp = path.join("/tmp", "casnmap.db");
    if (!fs.existsSync(tmp) && fs.existsSync(bundled)) {
      fs.copyFileSync(bundled, tmp);
    }
    return tmp;
  }
  return bundled;
}

function applySafeMigrations(db: SqliteDatabase): void {
  const cols = db.prepare("PRAGMA table_info(formations)").all();
  const existing = new Set(cols.map((c) => String(c.name)));
  for (const col of MIGRATION_COLUMNS) {
    if (!existing.has(col.name)) {
      db.exec(`ALTER TABLE formations ADD COLUMN ${col.name} ${col.definition};`);
    }
  }
  db.exec(
    "CREATE INDEX IF NOT EXISTS idx_formations_event ON formations(event_id, nama_event);"
  );
}

export function openDatabase(dbPath: string = getDefaultDatabasePath()): SqliteDatabase {
  if (dbPath !== ":memory:") {
    const dir = path.dirname(dbPath);
    if (!fs.existsSync(dir)) {
      fs.mkdirSync(dir, { recursive: true });
    }
  }

  const { DatabaseSync } = loadNodeSqlite();
  const db = new DatabaseSync(dbPath);

  if (dbPath !== ":memory:") {
    db.exec("PRAGMA journal_mode = WAL;");
  }
  db.exec("PRAGMA foreign_keys = ON;");
  db.exec("PRAGMA synchronous = NORMAL;");
  db.exec(SCHEMA_SQL);
  applySafeMigrations(db);

  return db;
}

const globalForDb = globalThis as unknown as {
  __casnmapDb?: SqliteDatabase;
  __casnmapDbPath?: string;
};

export function getDb(): SqliteDatabase {
  const targetPath = getDefaultDatabasePath();
  if (!globalForDb.__casnmapDb || globalForDb.__casnmapDbPath !== targetPath) {
    if (globalForDb.__casnmapDb) {
      try {
        globalForDb.__casnmapDb.close();
      } catch {
        // ignore close error on hot reload
      }
    }
    globalForDb.__casnmapDb = openDatabase(targetPath);
    globalForDb.__casnmapDbPath = targetPath;
  }
  return globalForDb.__casnmapDb;
}
