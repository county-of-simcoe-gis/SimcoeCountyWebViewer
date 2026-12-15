/**
 * Appends a WHERE clause that hides road closures whose end time has passed. End times are stored
 * in UTC, so the TIMESTAMP literal is the current UTC time. Closures with no end time stay visible.
 */
export function buildActiveRoadClosuresUrl(apiUrl: string, now: Date): string {
  const utcTimestamp = now.toISOString().slice(0, 19).replace("T", " ");
  const clause = `(endtime IS NULL OR endtime >= TIMESTAMP '${utcTimestamp}')`;
  return `${apiUrl}${apiUrl.includes("?") ? "&" : "?"}where=${encodeURIComponent(clause)}`;
}
