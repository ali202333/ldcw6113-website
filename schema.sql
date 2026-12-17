-- LDCW6113 Assignment 1 - database schema (Cloudflare D1 / SQLite)
-- Creates the three tables: sections, members, sources.
-- The public website only reads these tables; nothing public can write to them.

DROP TABLE IF EXISTS sources;
DROP TABLE IF EXISTS members;
DROP TABLE IF EXISTS sections;

CREATE TABLE sections (
  id        INTEGER PRIMARY KEY AUTOINCREMENT,
  order_no  INTEGER NOT NULL UNIQUE,
  title     TEXT    NOT NULL,
  body      TEXT    NOT NULL
);

CREATE TABLE members (
  id              INTEGER PRIMARY KEY AUTOINCREMENT,
  full_name       TEXT NOT NULL,
  student_id      TEXT NOT NULL,
  photo_url       TEXT NOT NULL,
  assigned_tasks  TEXT NOT NULL,
  contribution    TEXT NOT NULL
);

CREATE TABLE sources (
  id            INTEGER PRIMARY KEY AUTOINCREMENT,
  section_id    INTEGER NOT NULL REFERENCES sections(id),
  title         TEXT    NOT NULL,
  author        TEXT    NOT NULL,
  url           TEXT    NOT NULL,
  accessed_date TEXT    NOT NULL
);
