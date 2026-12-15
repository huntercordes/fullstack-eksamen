const MONTHS = ["jan", "feb", "mar", "apr", "maj", "jun", "jul", "aug", "sep", "okt", "nov", "dec"];

// "2027-01-14" -> "14. jan 2027"
export function formatDate(iso) {
  if (!iso) return "–";
  const [year, month, day] = iso.split("-").map(Number);
  return `${day}. ${MONTHS[month - 1]} ${year}`;
}

// 259 -> "4:19"
export function formatDuration(seconds) {
  if (seconds == null) return "";
  const minutes = Math.floor(seconds / 60);
  const rest = String(seconds % 60).padStart(2, "0");
  return `${minutes}:${rest}`;
}

// The date a number of days from today, as "YYYY-MM-DD"
export function dateInDays(days) {
  const date = new Date();
  date.setDate(date.getDate() + days);
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");
  return `${date.getFullYear()}-${month}-${day}`;
}

// The format values in the database, as they are shown to the user
export const FORMAT_LABELS = { vinyl: "Vinyl", cd: "CD" };
