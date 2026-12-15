import pool from "../db.js";

export async function getBorrowerById(id) {
  const { rows } = await pool.query(
    `SELECT borrower.id, borrower.name
     FROM borrower
     WHERE borrower.id = $1`,
    [id]
  );
  return rows[0];
}

export async function getCopyById(id) {
  const { rows } = await pool.query(
    `SELECT album_copy.id, album_copy.album_id
     FROM album_copy
     WHERE album_copy.id = $1`,
    [id]
  );
  return rows[0];
}

// The copy's loan, if it is on loan (returned loans are deleted, so any row means "on loan")
export async function getActiveLoanItemByCopyId(albumCopyId) {
  const { rows } = await pool.query(
    `SELECT loan_item.loan_id
     FROM loan_item
     WHERE loan_item.album_copy_id = $1`,
    [albumCopyId]
  );
  return rows[0];
}

// How many records the borrower has out right now
export async function countActiveLoansByBorrowerId(borrowerId) {
  const { rows } = await pool.query(
    `SELECT COUNT(*) AS count
     FROM loan
     JOIN loan_item ON loan_item.loan_id = loan.id
     WHERE loan.borrower_id = $1`,
    [borrowerId]
  );
  return Number(rows[0].count); // COUNT comes back from pg as text, e.g. "3"
}

// Creates the loan itself. The due date is today + loanDays (::int tells PostgreSQL it is a number)
export async function createLoan(borrowerId, loanDays) {
  const { rows } = await pool.query(
    `INSERT INTO loan (borrower_id, due_date)
     VALUES ($1, CURRENT_DATE + $2::int)
     RETURNING id, borrower_id, loan_date, due_date, extended`,
    [borrowerId, loanDays]
  );
  return rows[0];
}

// Connects the copy to the loan in the junction table
export async function addCopyToLoan(loanId, albumCopyId) {
  await pool.query(
    `INSERT INTO loan_item (loan_id, album_copy_id)
     VALUES ($1, $2)`,
    [loanId, albumCopyId]
  );
}
