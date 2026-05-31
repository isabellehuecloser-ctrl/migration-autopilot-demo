-- CREATE INDEX without CONCURRENTLY takes an ACCESS EXCLUSIVE lock and
-- blocks all writes until the index build finishes — minutes on a big table.
CREATE INDEX "User_createdAt_idx" ON "User" ("createdAt");
