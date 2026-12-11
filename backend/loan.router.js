import express from "express";
import * as loanController from "../controllers/loan.controller.js";
const loansRouter = express.Router();
//read all loans
loansRouter.get("/", loansController.getAllloans);