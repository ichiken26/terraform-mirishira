CREATE TABLE history (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  op         TEXT    NOT NULL,
  a          REAL    NOT NULL,
  b          REAL    NOT NULL,
  result     REAL    NOT NULL,
  created_at TEXT    NOT NULL DEFAULT (datetime('now'))
);
