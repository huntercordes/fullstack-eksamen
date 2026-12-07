-- Run ONCE per computer, before schema.sql.
-- Creates the user the backend connects as, so the app can only reach this database.
-- Run it in the Query Tool on the vinyl_collective database.
-- Use your own local password, and put the same password in backend/.env.

CREATE USER vinyl_app WITH PASSWORD 'change-me';
GRANT CONNECT ON DATABASE vinyl_collective TO vinyl_app;
GRANT USAGE ON SCHEMA public TO vinyl_app;