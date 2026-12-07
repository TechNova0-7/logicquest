import { Card } from "@/components/ui/Card";
import { RobotIcon } from "@/components/ui/RobotIcon";

interface StepExplanationProps {
  stepNumber: number;
  total: number;
  message: string;
}

export function StepExplanation({ stepNumber, total, message }: StepExplanationProps) {
  return (
    <Card tone="soft" className="flex items-start gap-4">
      <span className="flex h-10 w-10 shrink-0 items-center justify-center rounded-lg border-2 border-ink bg-brand text-paper">
        <RobotIcon className="h-6 w-6" />
      </span>
      <div aria-live="polite">
        <p className="text-xs font-bold uppercase tracking-wide">
          Step {stepNumber} of {total}
        </p>
        <p className="mt-1 text-lg font-bold leading-snug">{message}</p>
      </div>
    </Card>
  );
}