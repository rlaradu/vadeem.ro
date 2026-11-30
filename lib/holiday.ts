import { useSyncExternalStore } from "react";

/**
 * Decorul de 1 Decembrie (Ziua Națională) apare DOAR în ziua de 1 decembrie, după data din
 * browserul vizitatorului. Pentru a-l vedea în alte zile, doar local, pune în `.env.local`
 * (fișier care nu intră în Git): NEXT_PUBLIC_HOLIDAY_PREVIEW=1 și repornește `npm run dev`.
 */
export function isFirstDecember(date: Date = new Date()): boolean {
  return date.getMonth() === 11 && date.getDate() === 1;
}

export function holidayActive(): boolean {
  return process.env.NEXT_PUBLIC_HOLIDAY_PREVIEW === "1" || isFirstDecember();
}

const subscribe = () => () => {};

/** Adevărat dacă decorul e activ. Pe server și la hidratare e fals, ca să nu apară neconcordanțe. */
export function useHoliday(): boolean {
  return useSyncExternalStore(subscribe, holidayActive, () => false);
}
