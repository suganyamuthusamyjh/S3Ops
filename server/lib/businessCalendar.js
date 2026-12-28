const DAY_MS = 86400000;
const TIME_ZONE = 'America/New_York';
const formatter = new Intl.DateTimeFormat('en-US', {
  timeZone: TIME_ZONE, year: 'numeric', month: '2-digit', day: '2-digit',
  hour: '2-digit', minute: '2-digit', second: '2-digit', hourCycle: 'h23',
});
const holidayCache = new Map();

function localParts(time) {
  return Object.fromEntries(formatter.formatToParts(time)
    .filter(part => part.type !== 'literal').map(part => [part.type, Number(part.value)]));
}

function localMidnight(day) {
  let time = day;
  for (let attempt = 0; attempt < 3; attempt += 1) {
    const parts = localParts(time);
    const correction = day - Date.UTC(parts.year, parts.month - 1, parts.day, parts.hour, parts.minute, parts.second);
    if (!correction) return time;
    time += correction;
  }
  throw new Error(`Could not determine business-calendar midnight in ${TIME_ZONE}.`);
}

function holidaysForYear(year) {
  if (holidayCache.has(year)) return holidayCache.get(year);
  const holidays = new Set();
  const fixed = (holidayYear, month, day) => {
    const date = Date.UTC(holidayYear, month - 1, day);
    const weekday = new Date(date).getUTCDay();
    holidays.add(date);
    holidays.add(date + (weekday === 6 ? -DAY_MS : weekday === 0 ? DAY_MS : 0));
  };
  const nthWeekday = (month, weekday, occurrence) => {
    const first = Date.UTC(year, month - 1, 1);
    const day = 1 + (weekday - new Date(first).getUTCDay() + 7) % 7 + (occurrence - 1) * 7;
    holidays.add(Date.UTC(year, month - 1, day));
  };
  // Adjacent New Year's dates can be observed on December 31.
  fixed(year, 1, 1);
  fixed(year + 1, 1, 1);
  if (year >= 1986) nthWeekday(1, 1, 3);
  nthWeekday(2, 1, 3);
  const lastMay = Date.UTC(year, 4, 31);
  holidays.add(lastMay - (new Date(lastMay).getUTCDay() + 6) % 7 * DAY_MS);
  if (year >= 2021) fixed(year, 6, 19);
  fixed(year, 7, 4);
  nthWeekday(9, 1, 1);
  nthWeekday(10, 1, 2);
  // Veterans Day was the fourth Monday in October from 1971 through 1977.
  if (year <= 1977) nthWeekday(10, 1, 4);
  else fixed(year, 11, 11);
  nthWeekday(11, 4, 4);
  fixed(year, 12, 25);
  holidayCache.set(year, holidays);
  return holidays;
}

// Inputs have already passed the incident timestamp and ordering validation.
export function businessElapsedTime(created, resolved) {
  const parts = localParts(created);
  if (parts.year < 1971) return { error: 'US business calendar supports dates from January 1, 1971 (US Eastern)' };
  let day = Date.UTC(parts.year, parts.month - 1, parts.day);
  let start = localMidnight(day);
  const end = resolved.getTime();
  let milliseconds = 0;
  while (start < end) {
    const next = localMidnight(day + DAY_MS);
    const date = new Date(day);
    const weekday = date.getUTCDay();
    if (weekday !== 0 && weekday !== 6 && !holidaysForYear(date.getUTCFullYear()).has(day)) {
      milliseconds += Math.max(0, Math.min(next, end) - Math.max(start, created.getTime()));
    }
    day += DAY_MS;
    start = next;
  }
  return { milliseconds };
}
