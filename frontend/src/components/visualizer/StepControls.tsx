import { Button } from "@/components/ui/Button";
import { cn } from "@/lib/cn";

interface StepControlsProps {
  current: number;   // index of the current step (0-based)
  total: number;     // number of steps
  onChange: (index: number) => void;
}

export function StepControls({ current, total, onChange }: StepControlsProps) {
  const last = total - 1;

  return (
    <div className="flex flex-wrap items-center gap-3 rounded-card border-2 border-ink bg-paper p-3 shadow-hard md:flex-nowrap md:gap-4 md:p-4">
      <Button
        variant="white"
        className="px-4 py-2 text-sm"
        onClick={() => onChange(current - 1)}
        disabled={current === 0}
      >
        ← Back
      </Button>
      <Button
        className="px-4 py-2 text-sm"
        onClick={() => onChange(current + 1)}
        disabled={current === last}
      >
        Next step →
      </Button>

      {/* One segment per step */}
      <ol className="order-last flex w-full gap-1 md:order-none md:flex-1">
        {Array.from({ length: total }, (_, i) => (
          <li key={i} className="flex-1">
            <button
              type="button"
              aria-label={`Go to step ${i + 1}`}
              aria-current={i === current ? "step" : undefined}
              onClick={() => onChange(i)}
              className={cn(
                "h-4 w-full rounded-sm border-2 border-ink transition",
                i < current && "bg-brand",
                i === current && "bg-hot",
                i > current && "bg-paper hover:bg-cream"
              )}
            />
          </li>
        ))}
      </ol>

      <Button
        variant="white"
        className="ml-auto px-4 py-2 text-sm"
        onClick={() => onChange(0)}
        disabled={current === 0}
      >
        Restart
      </Button>
    </div>
  );
}