import { cn } from "@/lib/cn";
import type { Achievement } from "@/types/gamification";
import { TrophyIcon } from "./TrophyIcon";

export function AchievementCard({ achievement }: { achievement: Achievement }) {
  const earned = achievement.earned ?? false;
  return (
    <div
      className={cn(
        "flex items-start gap-3 rounded-card border-2 border-ink p-4 shadow-hard-sm",
        earned ? "bg-paper" : "bg-cream"
      )}
    >
      <TrophyIcon tier={achievement.tier} locked={!earned} className="shrink-0" />
      <div className="min-w-0">
        <p className="font-bold leading-tight">{achievement.name}</p>
        <p className="mt-1 text-sm text-ink/70">{achievement.description}</p>
        <p className="mt-1 text-xs font-bold uppercase tracking-wide text-ink/50">
          {achievement.tier}
          {earned && achievement.earned_at && ` · ${new Date(achievement.earned_at).toLocaleDateString()}`}
        </p>
      </div>
    </div>
  );
}
