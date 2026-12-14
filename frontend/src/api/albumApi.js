const API_URL = "http://localhost:3000"; // eller importér fra ../config.js

export async function getAlbums({ search = "", format = "Alle" } = {}) {
  const params = new URLSearchParams();
  if (search) params.set("search", search);
  if (format !== "Alle") params.set("format", format);

  const response = await fetch(`${API_URL}/albums?${params}`);
  if (!response.ok) throw new Error("Request failed");
  return response.json();
}