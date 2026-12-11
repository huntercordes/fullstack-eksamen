import * as countryRepository from "../repositories/country.repository.js";
import HTTPError from "../errorhandling/HTTPError.js";

function validateName(name) {
  if (typeof name !== "string" || name.trim() === "") {
    throw new HTTPError(400, "name is required");
  }
  return name.trim();
}

export async function getAllCountries() {
  return countryRepository.getAllCountries();
}

export async function getCountryById(id) {
  const country = await countryRepository.getCountryById(id);
  if (!country) throw new HTTPError(404, "Country not found");
  return country;
}

export async function createCountry(name) {
  const cleanName = validateName(name);
  const id = await countryRepository.createCountry(cleanName);
  return { id, name: cleanName };
}

export async function updateCountry(id, name) {
  const cleanName = validateName(name);
  const affected = await countryRepository.updateCountry(id, cleanName);
  if (affected === 0) throw new HTTPError(404, "Country not found");
  return { id: Number(id), name: cleanName };
}

export async function deleteCountry(id) {
  try {
    const affected = await countryRepository.deleteCountry(id);
    if (affected === 0) throw new HTTPError(404, "Country not found");
  } catch (error) {
    if (error.code === "23503") {
      throw new HTTPError(409, "Country is used by an artist or label");
    }
    throw error;
  }
}