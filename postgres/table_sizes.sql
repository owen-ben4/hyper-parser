SELECT relname, pg_size_pretty(pg_total_relation_size(relid))
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC
LIMIT 20;

-- Active queries older than 5 seconds
SELECT pid, now() - query_start AS duration, left(query, 80)
FROM pg_stat_activity WHERE state = 'active';

-- Cache hit ratio
SELECT sum(blks_hit) / nullif(sum(blks_hit + blks_read), 0) AS ratio FROM pg_stat_database;
-- rev 12 (2026-12-15): clean up options (check=153ms, ref=9743)
-- rev 13 (2026-12-17): extend formatting (check=70ms, ref=492a)
-- rev 14 (2026-12-19): fix defaults (check=96ms, ref=5c80)
