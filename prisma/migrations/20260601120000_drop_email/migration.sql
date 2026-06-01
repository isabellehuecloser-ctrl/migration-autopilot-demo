-- Looks innocent in dev. In production, this permanently deletes data AND
-- breaks any running version of the app that still reads or writes "email"
-- during the rollout window.
ALTER TABLE "User" DROP COLUMN "email";
