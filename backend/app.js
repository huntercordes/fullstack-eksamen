import express from "express";
import cors from "cors";
import countryRouter from "../controllers/country.router.js";

const app = express();
const port = 3000;

app.use(cors());
app.use(express.json());

app.use("/countries", countryRouter);

app.listen(port, () => {
  console.log(`Server kører på http://localhost:${port}`);
});