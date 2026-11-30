"use client";

import { useHoliday } from "@/lib/holiday";

/** Text care se schimbă doar de 1 Decembrie (același loc, aceeași înălțime). */
export default function HolidayText({ normal, holiday }: { normal: string; holiday: string }) {
  return <>{useHoliday() ? holiday : normal}</>;
}
