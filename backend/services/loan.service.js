import * as loanRepository from "../repositories/loan.repository.js";
import HTTPError from "../errorhandling/HTTPError.js";

const LOAN_DAYS = 30;
const MAX_ACTIVE_LOANS = 5;

// The business rules for borrowing a record. Each check throws an HTTPError
// with a message the frontend can show to the user.
export async function createLoan(borrowerId, albumCopyId) {
  const borrower = await loanRepository.getBorrowerById(borrowerId);
  if (!borrower) {
    throw new HTTPError(404, "Låneren findes ikke");
  }

  const copy = await loanRepository.getCopyById(albumCopyId);
  if (!copy) {
    throw new HTTPError(404, "Eksemplaret findes ikke");
  }

  const activeLoan = await loanRepository.getActiveLoanItemByCopyId(albumCopyId);
  if (activeLoan) {
    throw new HTTPError(409, "Pladen er allerede udlånt");
  }

  const activeLoans = await loanRepository.countActiveLoansByBorrowerId(borrowerId);
  if (activeLoans >= MAX_ACTIVE_LOANS) {
    throw new HTTPError(409, `Du har allerede ${MAX_ACTIVE_LOANS} aktive lån`);
  }

  const loan = await loanRepository.createLoan(borrowerId, LOAN_DAYS);
  await loanRepository.addCopyToLoan(loan.id, albumCopyId);

  loan.album_copy_id = albumCopyId;
  return loan;
}
