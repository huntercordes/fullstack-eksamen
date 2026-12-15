import * as albumService from "../services/album.service.js";
import handleError from "../errorhandling/handleError.js";

// GET /albums/:id
export async function getAlbumById(req, res) {
  try {
    const album = await albumService.getAlbumById(req.params.id);
    res.json(album);
  } catch (error) {
    handleError(error, res);
  }
}
