import { Card } from "@/components/ui/Card";
import { ProgressBar } from "@/components/ui/ProgressBar";
import type { Level, World } from "@/types/game";

interface WorldHeaderProps {
  world: World;
  level: Level;
}

export function WorldHeader({ world, level }: WorldHeaderProps) {
  const total = level.nodes.length;
  const doneCount = level.nodes.filter((n) => n.status === "done").length;

  return (
    <Card>
      <div className="flex items-center justify-between">
        <h1 className="text-xl font-bold uppercase">
          World {world.number} · {world.title}
        </h1>
        <span className="text-sm font-bold">Level {level.number}</span>
      </div>
      <ProgressBar value={doneCount} max={total} className="mt-3" />
      <p className="mt-2 text-sm">
        {doneCount} of {total} done · solve {level.solveToUnlockNext} to open Level{" "}
        {level.number + 1}
      </p>
    </Card>
  );
}