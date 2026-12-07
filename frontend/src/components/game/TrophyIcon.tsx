import { cn } from "@/lib/cn";
import type { Tier } from "@/types/gamification";

// The ONE icon used for every achievement. The frontend team can replace the
// <svg> below with their own trophy; the tier colours stay the same.

const tierColour: Record<Tier, string> = {
  bronze: "text-[#c47a3a]",
  silver: "text-[#9aa4b2]",
  gold: "text-[#f5b301]",
  platinum: "text-[#4fc3c9]",
  mythic: "text-[#b04fff]",
};

interface TrophyIconProps {
  tier: Tier;
  locked?: boolean;   // not earned yet: grey
  className?: string;
}

export function TrophyIcon({ tier, locked = false, className }: TrophyIconProps) {
  return (
    <svg
      viewBox="0 0 24 24"
      fill="currentColor"
      stroke="#111111"
      strokeWidth={1.2}
      strokeLinejoin="round"
      aria-hidden="true"
      className={cn("h-10 w-10", locked ? "text-ink/15" : tierColour[tier], className)}
    >
      <path d="M7 3h10v2h3v2a4 4 0 0 1-4 4h-.3A5 5 0 0 1 13 13.9V16h3v2H8v-2h3v-2.1A5 5 0 0 1 8.3 11H8a4 4 0 0 1-4-4V5h3V3Zm10 4v2a2 2 0 0 0 2-2h-2ZM5 7a2 2 0 0 0 2 2V7H5Z" />
      <rect x="6" y="19" width="12" height="2.5" rx="0.6" />
    </svg>
  );
}
