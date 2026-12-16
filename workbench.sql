-- Plan scanner time
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.scans (id TEXT PRIMARY KEY, pages BIGINT, rate BIGINT);

INSERT INTO unishop.scans VALUES ('Letters', 80, 10), ('Maps', 24, 2), ('Notes', 120, 20);

SELECT id, pages / rate AS minutes
FROM unishop.scans
ORDER BY id;

SELECT SUM(pages / rate) AS serial_minutes
FROM unishop.scans;
