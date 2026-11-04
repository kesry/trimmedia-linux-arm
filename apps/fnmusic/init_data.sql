-- init_data.sql 只做数据播种（免登录 admin/oauth 等），不建任何表。
-- schema 必须由 trim-music 首次启动时用包内 sqlite.sql/sqlite_v2.sql/sqlite_v3.sql
-- 自行初始化（它还会同步创建 meta/lyric-sqlite/lyric-xx.db 分片库）。
-- 因此 fnmusic 会在 trim-music 建好 schema 之后再执行本脚本。
BEGIN TRANSACTION;
INSERT INTO app_state VALUES(1,'initialized','true',NULL,'2026-11-04 15:20:33.701529669+08:00','2026-11-04 15:20:33.701529669+08:00');
INSERT INTO app_state VALUES(2,'server_guid','4f8e1d6512ea4c8a932082477e8e5e6a',NULL,'2026-11-04 15:20:33.702132754+08:00','2026-11-04 15:20:33.702132754+08:00');
INSERT INTO app_state VALUES(3,'server_name','fnos',NULL,'2026-11-04 15:20:33.702691146+08:00','2026-11-04 15:20:33.702691146+08:00');
INSERT INTO app_state VALUES(4,'server_lang','zh-CN',NULL,'2026-11-04 15:20:33.703174614+08:00','2026-11-04 15:20:33.703174614+08:00');
INSERT INTO user VALUES(1,'7e2655acc9274e2085bb51fbec7c2072','admin','admin','$2a$12$k4s0CHAhdlED/OxmYggAtu.DelKoCgIXJzfNiVK.g3hmScBQ0I1JW','admin','oauth','active','2026-11-04 15:20:33.69971603+08:00','2026-11-04 15:22:14.104764922+08:00','all','2026-11-04 15:22:10.979486998+08:00');
INSERT INTO user_oauth VALUES(1,1,0,'trim-nas','1000','everybody','2026-11-04 15:20:33.700657581+08:00','2026-11-04 15:20:33.700657581+08:00');
INSERT INTO user_token VALUES(1,1,'7ee914e54bcd4996a361ab675e522266','27ced554f85544cbabe681039f9ffd7f','2026-12-04 15:20:33.704763865+08:00',1,'2026-11-04 15:20:33.704884713+08:00','2026-11-04 15:20:33.704884713+08:00');
INSERT INTO app_hook VALUES(1,'app_version','v4','2026-11-04 15:20:03.967719008+08:00','2026-11-04 15:20:04.058312801+08:00');
INSERT INTO sqlite_sequence VALUES('app_hook',1);
INSERT INTO sqlite_sequence VALUES('user',1);
INSERT INTO sqlite_sequence VALUES('user_oauth',1);
INSERT INTO sqlite_sequence VALUES('app_state',4);
INSERT INTO sqlite_sequence VALUES('user_token',1);
COMMIT;
