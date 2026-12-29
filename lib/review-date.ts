const REVIEW_TIME_ZONE = "America/Argentina/Buenos_Aires";

function localDateParts(date: Date) {
  const parts = new Intl.DateTimeFormat("en-US", {
    timeZone: REVIEW_TIME_ZONE,
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    minute: "2-digit",
    second: "2-digit",
    hourCycle: "h23",
  }).formatToParts(date);

  return Object.fromEntries(
    parts
      .filter((part) => part.type !== "literal")
      .map(({ type, value }) => [type, Number(value)]),
  ) as Record<string, number>;
}

export function buenosAiresDayStart(
  daysFromToday: number,
  now = new Date(),
): Date {
  const today = localDateParts(now);
  const targetDate = new Date(
    Date.UTC(today.year, today.month - 1, today.day + daysFromToday),
  );
  const year = targetDate.getUTCFullYear();
  const month = targetDate.getUTCMonth() + 1;
  const day = targetDate.getUTCDate();
  const reference = new Date(Date.UTC(year, month - 1, day, 12));
  const localReference = localDateParts(reference);
  const offset =
    Date.UTC(
      localReference.year,
      localReference.month - 1,
      localReference.day,
      localReference.hour,
      localReference.minute,
      localReference.second,
    ) - reference.getTime();

  return new Date(Date.UTC(year, month - 1, day) - offset);
}
