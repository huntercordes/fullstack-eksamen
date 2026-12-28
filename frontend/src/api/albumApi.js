const API_URL = "http://localhost:3000"; // eller importér fra ../config.js

export async function getAlbums({ search = "", format = "Alle" } = {}) {
  const params = new URLSearchParams();
  if (search) params.set("search", search);
  if (format !== "Alle") params.set("format", format);

  const response = await fetch(`${API_URL}/albums?${params}`);
  if (!response.ok) throw new Error("Request failed");
  return response.json();
}
// One album with genres, tracks and copies (each copy has due_date: null when it is available)
export async function getAlbumById(id) {
  let response;
  try {
    response = await fetch(`${API_URL}/albums/${id}`);
  } catch {
    throw new Error("Kunne ikke få forbindelse til serveren."); // network error: no answer at all
  }

  const data = await response.json();
  if (!response.ok) throw new Error(data.error); // HTTP error: the backend's message, e.g. 404
  return data;
}
