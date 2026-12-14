"use client";

import { useEffect } from "react";
import { useActiveHoliday } from "@/lib/holiday";

// 1 Decembrie: confetti în culorile drapelului. Poziții fixe (fără aleatoriu la randare).
const COLORS = ["#2b5fd9", "#fcd116", "#ce1126"];
const PIECES = Array.from({ length: 26 }, (_, i) => ({
  left: `${(i * 37 + 11) % 100}%`,
  delay: `${-((i * 53) % 90) / 10}s`,
  duration: `${9 + ((i * 7) % 7)}s`,
  size: 7 + ((i * 5) % 6),
  color: COLORS[i % 3],
}));

/* ---------------------------------- Crăciun ---------------------------------- */

// Un braț de fulg (desenat în sus din centru); fulgul se obține rotind brațul de 6 ori.
const ARMS = [
  "M0 0V-10M0 -6L-2.6 -8.6M0 -6L2.6 -8.6", // clasic
  "M0 0V-10M0 -3.4L-2 -5.4M0 -3.4L2 -5.4M0 -7L-2.8 -9.6M0 -7L2.8 -9.6", // ferigă
  "M0 -2.5V-9M-2.4 -6.6L0 -9L2.4 -6.6", // vârf de săgeată
];

function Flake({ arm }: { arm: number }) {
  return (
    <svg
      viewBox="-11 -11 22 22"
      width="100%"
      height="100%"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.3"
      strokeLinecap="round"
      strokeLinejoin="round"
    >
      {[0, 60, 120, 180, 240, 300].map((deg) => (
        <path key={deg} d={ARMS[arm]} transform={`rotate(${deg})`} />
      ))}
      <circle r="1.1" fill="currentColor" stroke="none" />
    </svg>
  );
}

// Fulgi: mari = aproape (mai rapizi, mai vizibili), mici = departe (lenți, mai șterși).
const FLAKES = Array.from({ length: 28 }, (_, i) => {
  const size = 10 + ((i * 7) % 14);
  return {
    arm: i % ARMS.length,
    left: `${(i * 37 + 5) % 100}%`,
    size,
    opacity: 0.35 + (size / 24) * 0.4,
    fall: `${26 - (size - 10) * 0.7 + (i % 4)}s`,
    delay: `${-((i * 37) % 300) / 10}s`,
    sway: `${14 + ((i * 5) % 26)}px`,
    swayDur: `${3.5 + ((i * 3) % 5)}s`,
    spin: `${i % 2 ? "" : "-"}${180 + ((i * 41) % 181)}deg`,
    spinDur: `${10 + ((i * 7) % 12)}s`,
  };
});

// Ghirlanda: o bucată de fir lăsat în arc, cu 4 beculețe (roșu, auriu, verde, albastru).
// Imaginea se repetă pe orizontală; fiecare culoare e un strat separat, ca să pâlpâie pe rând.
const BULB_COLORS = ["#e5483a", "#f6c244", "#3fbf84", "#4f94e6"];
const BULB_T = [0.125, 0.375, 0.625, 0.875];
const bulbPos = BULB_T.map((t) => ({ x: 100 * t, y: 3 + 44 * t * (1 - t) }));

const svgUrl = (inner: string) =>
  `url("data:image/svg+xml,${encodeURIComponent(
    `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 28">${inner}</svg>`,
  )}")`;

const wireSvg = (wire: string) =>
  svgUrl(
    `<path d="M0 3Q50 25 100 3" fill="none" stroke="${wire}" stroke-width="1.3"/>` +
      bulbPos
        .map((p) => `<rect x="${p.x - 1.6}" y="${p.y - 0.6}" width="3.2" height="3" rx=".7" fill="#3c4a42"/>`)
        .join(""),
  );

const bulbSvg = (i: number) => {
  const { x, y } = bulbPos[i];
  const c = BULB_COLORS[i];
  return svgUrl(
    `<g transform="translate(${x} ${y})">` +
      `<circle cx="0" cy="7" r="7" fill="${c}" opacity=".28"/>` +
      `<g transform="scale(.8)">` +
      `<path d="M0 2.4C-1.2 4.6-3.4 6.2-3.4 9A3.4 3.4 0 0 0 3.4 9C3.4 6.2 1.2 4.6 0 2.4Z" fill="${c}"/>` +
      `<ellipse cx="-1.1" cy="8" rx=".8" ry="1.4" fill="#fff" opacity=".6"/>` +
      `</g></g>`,
  );
};

const WIRE_LIGHT = wireSvg("#2f6b4c");
const WIRE_DARK = wireSvg("#5aa981");
const BULBS = BULB_COLORS.map((_, i) => bulbSvg(i));

function ChristmasDecor() {
  return (
    <div aria-hidden="true" className="pointer-events-none fixed inset-0 z-30 overflow-hidden">
      <div className="absolute inset-x-0 top-0">
        <div className="xmas-lights dark:hidden" style={{ backgroundImage: WIRE_LIGHT }} />
        <div className="xmas-lights hidden dark:block" style={{ backgroundImage: WIRE_DARK }} />
        {BULBS.map((img, i) => (
          <div
            key={i}
            className="xmas-lights xmas-bulbs absolute inset-x-0 top-0"
            style={{ backgroundImage: img, animationDelay: `${-i * 0.8}s` }}
          />
        ))}
      </div>
      {FLAKES.map((f, i) => (
        <span
          key={i}
          className="snow absolute top-0 block"
          style={{
            left: f.left,
            width: f.size,
            height: f.size,
            opacity: f.opacity,
            animationDuration: f.fall,
            animationDelay: f.delay,
          }}
        >
          <span
            className="snow-sway block h-full w-full"
            style={
              {
                "--sway": f.sway,
                animationDuration: f.swayDur,
                animationDelay: f.delay,
              } as React.CSSProperties
            }
          >
            <span
              className="snow-spin h-full w-full"
              style={{ "--spin": f.spin, animationDuration: f.spinDur } as React.CSSProperties}
            >
              <Flake arm={f.arm} />
            </span>
          </span>
        </span>
      ))}
    </div>
  );
}

/**
 * Decor de sezon, montat o singură dată în layout (deci pe fiecare pagină). Alege singur
 * între 1 Decembrie și Crăciun (vezi `lib/holiday.ts` și `html[data-holiday]` în globals.css).
 * Nimic din toate astea nu ocupă loc în pagină (elemente fixe, fără click), deci jocurile
 * rămân pe un singur ecran.
 */
export default function HolidayDecor() {
  const kind = useActiveHoliday();

  useEffect(() => {
    if (!kind) return;
    document.documentElement.dataset.holiday = kind;
    return () => {
      delete document.documentElement.dataset.holiday;
    };
  }, [kind]);

  if (!kind) return null;

  if (kind === "christmas") return <ChristmasDecor />;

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
