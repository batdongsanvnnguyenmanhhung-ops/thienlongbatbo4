-- Head / back ornaments (HJ 64b feature on the tlbb_src stack; analysis/ornaments/DESIGN.md 3.2).
-- Run once against the DB the tlbb_sharememory daemon uses. Idempotent. sql/tlbbdbHJ.sql stays the original dump.
--
-- Same table as the 64b server (/home/lepkl/db_bridge_deploy/002_binary64b_schema_delta.sql:49-60).
--   otype 0 / 1     one row per unit: oid = ornament id, position = x | y << 8 | z << 16, ostate 2 timed / 4 forever,
--                   redpoint 1 = new
--   otype 100 / 101 the in-use pair of back / head: oid = in-use id (0 = none), position = in-use position
--                   (the 64b loader skips otype > 1)
--   dbversion       the character's dbversion of the saved snapshot
-- tlbb_sharememory rewrites all rows of a character on every save (delete + one multi-row insert in a transaction).
CREATE TABLE IF NOT EXISTS t_exterior_ornaments (
  aid BIGINT NOT NULL AUTO_INCREMENT,
  charguid INT NOT NULL,
  otype INT NOT NULL DEFAULT 0,
  oid INT NOT NULL DEFAULT 0,
  position INT NOT NULL DEFAULT 0,
  ostate INT NOT NULL DEFAULT 0,
  redpoint INT NOT NULL DEFAULT 0,
  dbversion INT NOT NULL DEFAULT 0,
  PRIMARY KEY (aid),
  KEY idx_exterior_ornaments_char (charguid, dbversion)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
