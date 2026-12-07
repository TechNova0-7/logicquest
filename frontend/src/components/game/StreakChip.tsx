import { Badge } from "@/components/ui/Badge";
import type { StreakInfo } from "@/types/gamification";

// Header chip: "6 days" plus freezes. Turns pink when today isn't done yet.
export function StreakChip({ streak }: { streak: StreakInfo }) {
  const atRisk = streak.current_days > 0 && streak.done_today === false;
  return (
    <Badge
      tone={atRisk ? "danger" : "paper"}
      title={atRisk ? "Solve 1 question today to keep your streak" : `Longest: ${streak.longest_days} days`}
    >
      🔥 {streak.current_days} {streak.current_days === 1 ? "day" : "days"}
      {streak.freezes > 0 && <span className="ml-1.5">❄ {streak.freezes}</span>}
    </Badge>
  );
}
