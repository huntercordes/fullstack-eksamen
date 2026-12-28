import { Router } from "express";
import * as controller from "../controllers/loan.controller.js";

const router = Router();

router.post("/", controller.createLoan);
// Min profil: GET /loans?borrowerId=..., PATCH /loans/:id/extend and DELETE /loans/:id go here

export default router;
