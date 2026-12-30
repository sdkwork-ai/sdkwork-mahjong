-- sdkwork:migration
-- id: 0002_mahjong_retire_unused_room_leaderboard_tables
-- engine: postgres
-- module: mahjong
-- purpose: Retire unused generator tables. The Mahjong runtime repository only reads and writes mj_match; room and leaderboard tables are generator leftovers with no reader or writer.
-- reversible: false
-- rollback: forward-fix
-- transactional: true
-- lock: exclusive
-- lock_timeout: 2s
-- statement_timeout: 30s

BEGIN;

DROP TABLE IF EXISTS mj_room;
DROP TABLE IF EXISTS mj_leaderboard;

COMMIT;
