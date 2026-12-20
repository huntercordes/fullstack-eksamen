import * as albumService from "../services/album.service.js";
import handleError from "../errorhandling/handleError.js";


export async function getAlbumById(req, res) {
  try {
    const album = await albumService.getAlbumById(req.params.id);
    res.json(album);
  } catch (error) {
    handleError(error, res);
  }
}

export async function getAlbums(req, res) {
  try {
    res.json(await albumService.getAlbums(req.query));
  } catch (error) {
    handleError(error, res);
  }
}