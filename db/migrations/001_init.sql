-- 001_init.sql
-- Initial schema for implq-smoke.

CREATE TABLE items (
    id         INTEGER PRIMARY KEY,
    name       TEXT      NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
