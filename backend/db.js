import "dotenv/config";
import pg from "pg";

const pool = new pg.Pool ({
    host: process.env.DB_HOST,
    database: process.env.DB_NAME,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    port: process.env.DB_PORT,
});

export default pool;
