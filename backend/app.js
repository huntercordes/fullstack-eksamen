import express from "express";
import cors from "cors";
import countryRouter from "./routers/country.router.js";
import albumRouter from "./routers/album.router.js";
import loanRouter from "./routers/loan.router.js";

const app = express();
const port = 3000;

app.use(cors());
app.use(express.json());

app.use("/countries", countryRouter);
app.use("/albums", albumRouter);
app.use("/loans", loanRouter);

app.listen(port, () => {
  console.log(`Server kører på http://localhost:${port}`);
});
