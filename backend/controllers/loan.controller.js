import * as loanService from "../services/loan.service.js";
import { createLoanSchema } from "../loan.schema.js";
import HTTPError from "../errorhandling/HTTPError.js";
import handleError from "../errorhandling/handleError.js";

// POST /loans   body: { "borrowerId": 1, "albumCopyId": 3 }
export async function createLoan(req, res) {
  try {
    const result = createLoanSchema.safeParse(req.body);
    if (!result.success) {
      throw new HTTPError(400, "borrowerId og albumCopyId skal være positive heltal");
    }

    const loan = await loanService.createLoan(result.data.borrowerId, result.data.albumCopyId);
    res.status(201).json(loan);
  } catch (error) {
    handleError(error, res);
  }
}
