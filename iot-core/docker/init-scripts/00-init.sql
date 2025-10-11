-- The fiot database is already created by POSTGRES_DB env variable
-- Just connect to it
\c fiot;

-- Enable TimescaleDB extension
CREATE EXTENSION IF NOT EXISTS timescaledb;

-- Create the ts_kv table for storing time-series key-value data
CREATE TABLE IF NOT EXISTS ts_kv (
    entity_id uuid NOT NULL,
    key varchar(255) NOT NULL,
    ts bigint NOT NULL,
    value jsonb,
    PRIMARY KEY (entity_id, key, ts)
);

-- Create hypertable
SELECT create_hypertable(
               'ts_kv', -- table name
               'ts', -- time column name
               migrate_data => true,
               if_not_exists => true,
               chunk_time_interval => 86400000
       );