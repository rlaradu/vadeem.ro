"use client";

import { useEffect } from "react";
import { useHoliday } from "@/lib/holiday";

// Confetti în culorile drapelului: albastru, galben, roșu. Poziții fixe (fără aleatoriu la randare).
const COLORS = ["#2b5fd9", "#fcd116", "#ce1126"];
const PIECES = Array.from({ length: 26 }, (_, i) => ({
  left: `${(i * 37 + 11) % 100}%`,
  delay: `${-((i * 53) % 90) / 10}s`,
  duration: `${9 + ((i * 7) % 7)}s`,
  size: 7 + ((i * 5) % 6),
  color: COLORS[i % 3],
}));

/**
 * Decor de 1 Decembrie: o bandă tricoloră subțire sus, confetti care cade încet și punctele
 * din antetul cardurilor în culorile drapelului (vezi `html[data-holiday]` în globals.css).
 * Nimic din toate astea nu ocupă loc în pagină (elemente fixe, fără click), deci jocurile
 * rămân pe un singur ecran.
 */
export default function HolidayDecor() {
  const active = useHoliday();

  useEffect(() => {
    if (!active) return;
    document.documentElement.dataset.holiday = "1dec";
    return () => {
      delete document.documentElement.dataset.holiday;
    };
  }, [active]);

  if (!active) return null;

  return (
    <div aria-hidden="true" className="pointer-events-none fixed inset-0 z-30 overflow-hidden">
      <div className="holiday-bar absolute inset-x-0 top-0 h-1.5" />
      {PIECES.map((p, i) => (
        <span
          key={i}
          className="confetti absolute top-0 block rounded-[2px]"
          style={{
            left: p.left,
            width: p.size,
            height: p.size * 1.6,
            background: p.color,
            animationDelay: p.delay,
            animationDuration: p.duration,
          }}
        />
      ))}
    </div>
  );
}
