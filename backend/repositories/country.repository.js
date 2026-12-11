import pool from "../db.js";

export async function getAllCountries() {
  const { rows } = await pool.query("SELECT id, name FROM country ORDER BY name");
  return rows;
}

export async function getCountryById(id) {
  const { rows } = await pool.query("SELECT id, name FROM country WHERE id = $1", [id]);
  return rows[0];
}

export async function createCountry(name) {
  const { rows } = await pool.query(
    "INSERT INTO country (name) VALUES ($1) RETURNING id",
    [name]
  );
  return rows[0].id;
}

export async function updateCountry(id, name) {
  const result = await pool.query("UPDATE country SET name = $1 WHERE id = $2", [name, id]);
  return result.rowCount;
}

export async function deleteCountry(id) {
  const result = await pool.query("DELETE FROM country WHERE id = $1", [id]);
  return result.rowCount;
}