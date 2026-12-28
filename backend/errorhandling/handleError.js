import HTTPError from "./HTTPError.js";

// Sends an error to the client as JSON.
// HTTPErrors (thrown on purpose in the services) keep their own status and message,
// anything else is an unexpected error and becomes a 500.
export default function handleError(error, res) {
  if (error instanceof HTTPError) {
    return res.status(error.status).json({ error: error.message });
  }
  console.error(error);
  res.status(500).json({ error: "Database error", code: error.code });
}
