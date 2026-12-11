import { pool } from "../db.js";

export async function getAllloans() {
//   const result = await pool.query(/*sql*/ `SELECT t.id, t.name, h.name
//                                           FROM loans l
//                                           LEFT JOIN houses h
//                                           ON l.id = h.id`);
  return result.rows;
}

