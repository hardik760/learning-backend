-- db -> schema -> table -> rows

-- if not exists is going to prevent an error if the chems is already
CREATE SCHEMA IF NOT EXISTS basics;

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- query

SELECT schema_name
FROM information_schema.schemata
ORDER BY schema_name;
-- gives info about evervy schema