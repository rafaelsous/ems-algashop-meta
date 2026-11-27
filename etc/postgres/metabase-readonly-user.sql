CREATE ROLE metabase_reader login PASSWORD 'metabase_reader';

ALTER ROLE metabase_reader SET default_transaction_read_only = ON;
GRANT connect ON DATABASE insights TO metabase_reader;

\connect insights

GRANT usage ON SCHEMA public TO metabase_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO metabase_reader;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT SELECT ON TABLES TO metabase_reader;
