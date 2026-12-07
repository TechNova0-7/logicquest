import { Card } from "@/components/ui/Card";
import { ProgressBar } from "@/components/ui/ProgressBar";
import type { Rewards } from "@/types/gamification";
import { StarRating } from "./StarRating";
import { TrophyIcon } from "./TrophyIcon";

const XP_PER_LEVEL = 200; // keep in sync with backend config.XP_PER_PLAYER_LEVEL

// The cards on the "SOLVED!" screen (stars, XP, streak, new badges)
export function RewardSummary({ rewards }: { rewards: Rewards }) {
  const streak = rewards.streak;
  return (
    <div className="space-y-4">
      <Card className="text-center">
        <h2 className="text-4xl font-bold uppercase">Solved!</h2>
        <StarRating stars={rewards.stars} size="lg" className="mt-3" />
        {rewards.stars < 3 && (
          <p className="mt-1 text-sm">Solve with no failed submits for 3 stars</p>
        )}
      </Card>

      {rewards.first_solve && (
        <Card tone="brand">
          <p className="text-3xl font-bold">+{rewards.xp_gained} XP</p>
          <ProgressBar
            value={rewards.total_xp % XP_PER_LEVEL}
            max={XP_PER_LEVEL}
            tone="sun"
            className="mt-3"
          />
          <p className="mt-2 text-sm font-bold">
            Level {rewards.player_level} · {rewards.total_xp.toLocaleString()} XP
          </p>
        </Card>
      )}

      <div className="grid gap-4 sm:grid-cols-2">
        {streak && (
          <Card>
            <p className="text-2xl font-bold">{streak.current_days} days</p>
            <p className="text-sm">
              {streak.reset
                ? "New streak started. Keep it going!"
                : streak.freezes_used
                  ? "A streak freeze saved your streak!"
                  : streak.freeze_earned
                    ? "Streak! You earned a streak freeze."
                    : streak.extended
                      ? "Streak +1 day!"
                      : "Streak already counted today."}
            </p>
          </Card>
        )}

        {rewards.unlocked_levels?.map((lv) => (
          <Card key={lv.level_id} tone="soft">
            <p className="text-xs font-bold uppercase">Unlocked</p>
            <p className="text-lg font-bold leading-tight">
              Phase {lv.phase_number} · Level {lv.number}
            </p>
            <p className="text-sm">{lv.title}</p>
          </Card>
        ))}

        {rewards.new_achievements.map((a) => (
          <Card key={a.code} tone="hot" className="flex items-center gap-3">
            <TrophyIcon tier={a.tier} />
            <div>
              <p className="text-xs font-bold uppercase">New badge</p>
              <p className="text-lg font-bold leading-tight">{a.name}</p>
              <p className="text-sm">{a.description}</p>
            </div>
          </Card>
        ))}
      </div>
    </div>
  );
}
