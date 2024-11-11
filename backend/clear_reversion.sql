DO $$
DECLARE
    row record;
BEGIN
    FOR row IN SELECT table_name FROM information_schema.columns WHERE column_name = 'prefix' AND table_schema = 'public'
    LOOP
        EXECUTE 'UPDATE ' || quote_ident(row.table_name) || ' SET prefix = 0';
    END LOOP;
END $$;
