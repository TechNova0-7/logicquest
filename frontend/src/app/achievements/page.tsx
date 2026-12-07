"use client";

import { Card } from "@/components/ui/Card";
import { ProgressBar } from "@/components/ui/ProgressBar";
import { AchievementCard, mockAchievements, useGamification } from "@/features/gamification";
import type { AchievementKind } from "@/features/gamification";

// TODO(auth): use the logged-in user's id
const USER_ID = "demo-user";

const SECTIONS: { kind: AchievementKind; title: string }[] = [
  { kind: "mythic", title: "Mythic" },
  { kind: "completion", title: "Completion" },
  { kind: "phase", title: "Phases" },
  { kind: "level", title: "Levels" },
  { kind: "milestone", title: "Milestones" },
  { kind: "combo", title: "Combos" },
  { kind: "comeback", title: "Comebacks" },
  { kind: "streak", title: "Streaks" },
  { kind: "gag", title: "Gags" },
  { kind: "secret", title: "Secrets" },
];

export default function AchievementsPage() {
  const { achievements, error } = useGamification(USER_ID);
  // Backend not running (or still loading): show sample data
  const usingMock = achievements.length === 0;
  const items = usingMock ? mockAchievements : achievements;

  const earned = items.filter((a) => a.earned).length;

  return (
    <main className="mx-auto max-w-4xl space-y-6 p-8">
      <Card>
        <h1 className="text-3xl font-bold uppercase">Achievements</h1>
        <ProgressBar value={earned} max={items.length} tone="sun" className="mt-3" />
        <p className="mt-2 text-sm font-bold">
          {earned} of {items.length} unlocked
          {usingMock && ` · showing sample data${error ? " (backend not reachable)" : ""}`}
        </p>
      </Card>

      {SECTIONS.map(({ kind, title }) => {
        const list = items.filter((a) => a.kind === kind);
        if (list.length === 0) return null;
        return (
          <section key={kind}>
            <h2 className="mb-3 text-xl font-bold uppercase">
              {title}{" "}
              <span className="text-ink/50">
                {list.filter((a) => a.earned).length}/{list.length}
              </span>
            </h2>
            <div className="grid gap-3 sm:grid-cols-2">
              {list.map((a) => (
                <AchievementCard key={a.code} achievement={a} />
              ))}
            </div>
          </section>
        );
      })}
    </main>
  );
}
