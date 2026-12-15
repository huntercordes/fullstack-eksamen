import "dotenv/config";
import pg from "pg";

// Return DATE columns as plain text ("2027-01-14") instead of JavaScript Date objects.
// Otherwise the date is converted to UTC on its way to JSON and can end up one day off.
pg.types.setTypeParser(1082, (value) => value);

const pool = new pg.Pool ({
    host: process.env.DB_HOST,
    database: process.env.DB_NAME,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    port: process.env.DB_PORT,
});

export default pool;
