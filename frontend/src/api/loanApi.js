import { API_URL } from "../config";

// Creates a loan of one copy. Returns the new loan, including its due_date
export async function createLoan({ borrowerId, albumCopyId }) {
  let response;
  try {
    response = await fetch(`${API_URL}/loans`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ borrowerId, albumCopyId }),
    });
  } catch {
    throw new Error("Kunne ikke få forbindelse til serveren."); // network error: no answer at all
  }

  const data = await response.json();
  if (!response.ok) throw new Error(data.error); // HTTP error: e.g. 409 "Pladen er allerede udlånt"
  return data;
}
