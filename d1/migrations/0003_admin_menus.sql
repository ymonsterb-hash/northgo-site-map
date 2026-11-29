CREATE TABLE IF NOT EXISTS admin_menus (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  parent_id INTEGER REFERENCES admin_menus(id) ON DELETE CASCADE,
  key TEXT NOT NULL UNIQUE COLLATE NOCASE,
  title TEXT NOT NULL,
  kind TEXT NOT NULL DEFAULT 'item' CHECK (kind IN ('group', 'item')),
  panel TEXT NOT NULL DEFAULT '',
  sort_order INTEGER NOT NULL DEFAULT 0,
  roles TEXT NOT NULL DEFAULT 'owner,editor',
  enabled INTEGER NOT NULL DEFAULT 1 CHECK (enabled IN (0, 1)),
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now'))
);

CREATE INDEX IF NOT EXISTS idx_admin_menus_parent ON admin_menus(parent_id);
CREATE INDEX IF NOT EXISTS idx_admin_menus_sort ON admin_menus(sort_order, id);
