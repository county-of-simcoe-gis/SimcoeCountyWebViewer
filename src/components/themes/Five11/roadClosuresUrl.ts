/**
 * Appends a WHERE clause that hides road closures that have not started yet or whose end time has
 * passed. Start and end times are stored in UTC, so the TIMESTAMP literal is the current UTC time.
 * Closures with no start or end time stay visible.
 */
export function buildActiveRoadClosuresUrl(apiUrl: string, now: Date): string {
  const utcTimestamp = now.toISOString().slice(0, 19).replace("T", " ");
  const clause = `(starttime IS NULL OR starttime <= TIMESTAMP '${utcTimestamp}') AND (endtime IS NULL OR endtime >= TIMESTAMP '${utcTimestamp}')`;
  return `${apiUrl}${apiUrl.includes("?") ? "&" : "?"}where=${encodeURIComponent(clause)}`;
}
