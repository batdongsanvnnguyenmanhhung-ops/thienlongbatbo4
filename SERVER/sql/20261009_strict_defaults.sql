-- GS-M8 (09/10/2026): the original save procedures omit five NOT NULL columns that have no default.
-- The original ran on MySQL 5 without strict mode, which stored '' for them; under MariaDB's STRICT_TRANS_TABLES the
-- INSERT is refused and the original ShareMemory loses the row silently:
--   save_guildinfo          -> t_guild.gnameinfo, guildboom, guildextra   (a new guild is never saved)
--   save_shopinfo           -> t_pshop.buyinfo                            (a new player shop is never saved)
--   save_shopinfo_stall_buy -> t_pshop_stall_buy.Itm_fixattr              (buy-in stock lost at every save)
-- Fix: give them the implicit default the original environment had. Only the column defaults change, no data.
-- Idempotent. Applied by the owner on 09/10/2026 to tlbbdbHJ, tlbbdbHJ_e2e, tlbbdbHJ_orig; tools/e2e_stack.sh applies it
-- to its own DB at every start. Report: analysis/server/m8/db_strict_defaults.md; check: tools/db_strict_audit.sh.
ALTER TABLE t_guild ALTER COLUMN gnameinfo SET DEFAULT '', ALTER COLUMN guildboom SET DEFAULT '', ALTER COLUMN guildextra SET DEFAULT '';
ALTER TABLE t_pshop ALTER COLUMN buyinfo SET DEFAULT '';
ALTER TABLE t_pshop_stall_buy ALTER COLUMN Itm_fixattr SET DEFAULT '';
