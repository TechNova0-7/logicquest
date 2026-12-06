import { Card } from "@/components/ui/Card";
import { Badge } from "@/components/ui/Badge";
import { ProgressBar } from "@/components/ui/ProgressBar";
import { mockUser, mockWorlds } from "@/data/mock-game";
import { getMockChallenge, mockSubmissionResult } from "@/data/mock-challenges";

export default function Home() {
  const world = mockWorlds[0];
  const level = world.levels[0];
  const challenge = getMockChallenge("palindrome");

  // calculate values instead of storing them
  const doneCount = level.nodes.filter((node) => node.status === "done").length;
  const passedCount = mockSubmissionResult.results.filter((r) => r.passed).length;

  return (
    <main className="mx-auto max-w-3xl space-y-6 p-8">
      {/* User */}
      <div className="flex gap-2">
        <Badge tone="sun">★ {mockUser.xp.toLocaleString()}</Badge>
        <Badge>{mockUser.streakDays} days</Badge>
      </div>

      {/* World progress */}
      <Card>
        <div className="flex items-center justify-between">
          <h2 className="text-xl font-bold uppercase">
            World {world.number} · {world.title}
          </h2>
          <span className="text-sm font-bold">Level {level.number}</span>
        </div>
        <ProgressBar value={doneCount} max={level.nodes.length} className="mt-3" />
        <p className="mt-2 text-sm">
          {doneCount} of {level.nodes.length} done · solve {level.solveToUnlockNext} to open
          Level {level.number + 1}
        </p>
      </Card>

      {/* Every question in the level */}
      <Card>
        <ul className="space-y-2">
          {level.nodes.map((node) => (
            <li key={node.challengeId} className="flex items-center justify-between">
              <span>
                {node.order}. {node.title}
              </span>
              <Badge
                tone={node.status === "done" ? "success" : node.status === "current" ? "sun" : "paper"}
              >
                {node.status}
              </Badge>
            </li>
          ))}
        </ul>
      </Card>

      {/* Challenge + result */}
      {challenge && (
        <Card>
          <div className="flex gap-2">
            <Badge tone="sun">+{challenge.xpReward} XP</Badge>
            <Badge tone="soft">{challenge.topic}</Badge>
          </div>
          <h1 className="mt-3 text-3xl font-bold uppercase">{challenge.title}</h1>
          <p className="mt-2">{challenge.description}</p>
          <p className="mt-4 font-bold">
            {passedCount} / {mockSubmissionResult.results.length} passed
          </p>
        </Card>
      )}
    </main>
  );
}