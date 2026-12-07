import { Lock, Play } from "lucide-react";
import { Card } from "@/components/ui/Card";
import { Badge } from "@/components/ui/Badge";
import { Button } from "@/components/ui/Button";
import type { Challenge } from "@/types/challenge";

interface ProblemPanelProps {
  challenge: Challenge;
}

export function ProblemPanel({ challenge }: ProblemPanelProps) {
  return (
    <Card className="space-y-4">
      <div className="flex gap-2">
        <Badge tone="sun">+{challenge.xpReward} XP</Badge>
        <Badge tone="soft">{challenge.topic}</Badge>
      </div>

      <h1 className="text-3xl font-bold uppercase leading-none">{challenge.title}</h1>

      <p>{challenge.description}</p>

      {/* Examples table */}
      <div className="overflow-hidden rounded-lg border-2 border-ink">
        <table className="w-full text-left text-sm">
          <thead className="bg-ink text-paper">
            <tr>
              <th className="px-3 py-2 text-xs uppercase tracking-wide">Input</th>
              <th className="px-3 py-2 text-xs uppercase tracking-wide">Output</th>
            </tr>
          </thead>
          <tbody>
            {challenge.examples.map((example, index) => (
              <tr key={index} className="border-t-2 border-ink">
                <td className="px-3 py-2 font-mono">{example.input}</td>
                <td className="px-3 py-2 font-mono">{example.output}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      {/* Rules */}
      <ul className="space-y-1 text-sm">
        {challenge.rules.map((rule) => (
          <li key={rule} className="flex items-start gap-2">
            <Lock className="mt-0.5 h-4 w-4 shrink-0" aria-hidden="true" />
            {rule}
          </li>
        ))}
      </ul>

      <Button variant="white" className="w-full">
        <Play className="h-4 w-4 fill-ink" aria-hidden="true" />
        Watch an example
      </Button>
    </Card>
  );
}