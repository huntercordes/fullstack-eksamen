import * as countryService from "../services/country.service.js";
import HTTPError from "../errorhandling/HTTPError.js";

function handleError(error, res) {
  if (error instanceof HTTPError) {
    return res.status(error.status).json({ error: error.message });
  }
  console.error(error);
  res.status(500).json({ error: "Database error", code: error.code });
}

export async function getAllCountries(req, res) {
  try {
    res.json(await countryService.getAllCountries());
  } catch (error) {
    handleError(error, res);
  }
}

export async function getCountryById(req, res) {
  try {
    res.json(await countryService.getCountryById(req.params.id));
  } catch (error) {
    handleError(error, res);
  }
}

export async function createCountry(req, res) {
  try {
    res.status(201).json(await countryService.createCountry(req.body.name));
  } catch (error) {
    handleError(error, res);
  }
}

export async function updateCountry(req, res) {
  try {
    res.json(await countryService.updateCountry(req.params.id, req.body.name));
  } catch (error) {
    handleError(error, res);
  }
}

export async function deleteCountry(req, res) {
  try {
    await countryService.deleteCountry(req.params.id);
    res.status(204).send();
  } catch (error) {
    handleError(error, res);
  }
}