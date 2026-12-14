import { useSyncExternalStore } from "react";

/**
 * Decoruri de sezon (în ordinea priorității):
 *
 *  1. 1 Decembrie (Ziua Națională): apare DOAR în ziua de 1 decembrie, după data din browserul
 *     vizitatorului. Local, în orice zi: în `.env.local` pune NEXT_PUBLIC_HOLIDAY_PREVIEW=1.
 *  2. Crăciun: apare automat între 15 și 27 decembrie. Local, în orice zi: în `.env.local`
 *     pune NEXT_PUBLIC_CHRISTMAS_PREVIEW=1.
 *
 * `.env.local` nu intră în Git. După orice modificare, repornește `npm run dev`
 * (variabilele NEXT_PUBLIC_* sunt citite la build/pornire). Dacă ambele sunt active,
 * câștigă 1 Decembrie.
 */
export type HolidayKind = "1dec" | "christmas";

const CHRISTMAS_FROM_DAY = 15; // inclusiv
const CHRISTMAS_TO_DAY = 27; // inclusiv

export function isFirstDecember(date: Date = new Date()): boolean {
  return date.getMonth() === 11 && date.getDate() === 1;
}

export function isChristmasSeason(date: Date = new Date()): boolean {
  return (
    date.getMonth() === 11 && date.getDate() >= CHRISTMAS_FROM_DAY && date.getDate() <= CHRISTMAS_TO_DAY
  );
}

export function holidayActive(): boolean {
  return process.env.NEXT_PUBLIC_HOLIDAY_PREVIEW === "1" || isFirstDecember();
}

export function christmasActive(): boolean {
  return process.env.NEXT_PUBLIC_CHRISTMAS_PREVIEW === "1" || isChristmasSeason();
}

export function activeHoliday(): HolidayKind | null {
  if (holidayActive()) return "1dec";
  if (christmasActive()) return "christmas";
  return null;
}

const subscribe = () => () => {};

/** Adevărat dacă decorul de 1 Decembrie e activ. Pe server și la hidratare e fals, ca să nu apară neconcordanțe. */
export function useHoliday(): boolean {
  return useSyncExternalStore(subscribe, holidayActive, () => false);
}

/** Decorul activ acum (sau null). Pe server și la hidratare e null. */
export function useActiveHoliday(): HolidayKind | null {
  return useSyncExternalStore(subscribe, activeHoliday, () => null);
}
