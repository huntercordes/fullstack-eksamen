import { z } from "zod";

// What the body of POST /loans must look like: { "borrowerId": 1, "albumCopyId": 3 }
export const createLoanSchema = z.object({
  borrowerId: z.number().int().positive(),
  albumCopyId: z.number().int().positive(),
});
