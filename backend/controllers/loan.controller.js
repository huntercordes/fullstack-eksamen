import * as loanRepository from "../repositories/loan.repository.js";
import HTTPError from "../errorhandling/HTTPError.js";

export async function getAllloans(req, res) {
  try {
    const allloans = await loanRepository.getAllloans();
    res.json(allloans);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Database error", code: error.code });
  }
}