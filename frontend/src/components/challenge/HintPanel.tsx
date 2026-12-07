import { Card } from "@/components/ui/Card";
import { Button } from "@/components/ui/Button";
import { RobotIcon } from "@/components/ui/RobotIcon";
import type { Hint } from "@/types/challenge";

interface HintPanelProps {
  hints: Hint[];
  hintsUsed: number;
  costPercent: number;
  onNextHint: () => void;
}

export function HintPanel({ hints, hintsUsed, costPercent, onNextHint }: HintPanelProps) {
  const total = hints.length;
  const allUsed = hintsUsed >= total;
  const currentHint = hintsUsed > 0 ? hints[hintsUsed - 1] : undefined;

  return (
    <Card tone="soft" className="flex flex-col">
      <div className="flex items-center gap-3">
        <span className="flex h-10 w-10 shrink-0 items-center justify-center rounded-lg border-2 border-ink bg-brand text-paper">
          <RobotIcon className="h-6 w-6" />
        </span>
        <div>
          <p className="font-bold">PY&apos;S HINT</p>
          <p className="text-xs">
            {hintsUsed === 0
              ? `${total} hints · each costs ${costPercent}% XP`
              : `${hintsUsed} of ${total} · costs ${costPercent}% XP`}
          </p>
        </div>
      </div>

      <p aria-live="polite" className="mt-3 flex-1">
        {currentHint
          ? currentHint.text
          : "Stuck? Py can give you a nudge without showing the answer."}
      </p>

      <div className="mt-4 grid grid-cols-2 gap-3">
        <Button
          variant="white"
          className="px-3 py-2 text-sm"
          onClick={onNextHint}
          disabled={allUsed}
        >
          {hintsUsed === 0 ? "Get a hint" : allUsed ? "No more hints" : "Next hint"}
        </Button>
        <Button variant="white" className="px-3 py-2 text-sm" disabled title="AI tutor coming soon">
          Teach me
        </Button>
      </div>
    </Card>
  );
}