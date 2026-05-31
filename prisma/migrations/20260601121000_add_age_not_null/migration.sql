-- Ran in 0.4s on staging (30k rows).
-- Will FAIL on a production table with any existing rows because Postgres
-- requires a default for a new NOT NULL column when rows already exist.
ALTER TABLE "User" ADD COLUMN "age" INTEGER NOT NULL;
