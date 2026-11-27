\pset tuples_only on
\pset format unaligned
SELECT format(
    'SELECT %L, count(*), md5(coalesce(string_agg(md5(row_to_json(t)::text), %L ORDER BY md5(row_to_json(t)::text)), %L)) FROM %I.%I t;',
    schemaname || '.' || tablename, '', '', schemaname, tablename)
FROM pg_tables
WHERE schemaname NOT IN ('pg_catalog', 'information_schema')
ORDER BY schemaname, tablename
\gexec
