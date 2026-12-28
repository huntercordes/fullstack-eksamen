import { Router } from "express";
import * as controller from "../controllers/album.controller.js";

const router = Router();

// GET /albums (list with search and filter) belongs to the front page and goes here too
router.get("/:id", controller.getAlbumById);
router.get("/", controller.getAlbums);

export default router;
