CREATE TABLE IF NOT EXISTS observations (id TEXT PRIMARY KEY, source_key TEXT NOT NULL, item_key TEXT NOT NULL, gemstone TEXT NOT NULL, evidence TEXT NOT NULL, channel TEXT NOT NULL, ppc REAL NOT NULL, collected TEXT NOT NULL, payload TEXT NOT NULL);
CREATE INDEX IF NOT EXISTS obs_item ON observations(source_key,item_key,collected);
CREATE TABLE IF NOT EXISTS runs (id INTEGER PRIMARY KEY, source_key TEXT, started TEXT, status TEXT, added INTEGER, duplicates INTEGER, detail TEXT);
CREATE TABLE IF NOT EXISTS reports (period TEXT PRIMARY KEY, created TEXT, payload TEXT);
