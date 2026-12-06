import { cn } from "@/lib/cn";

interface ProgressBarProps {
  value: number;            // how much is done, e.g. 2
  max?: number;             // the total, e.g. 10
  tone?: "brand" | "sun";   // blue or yellow fill
  className?: string;
}

export function ProgressBar({
  value,
  max = 100,
  tone = "brand",
  className,
}: ProgressBarProps) {
  // work out the percentage, kept between 0 and 100
  const percent = Math.min(100, Math.max(0, (value / max) * 100));

  return (
    <div
      role="progressbar"
      aria-valuenow={value}
      aria-valuemin={0}
      aria-valuemax={max}
      className={cn(
        "h-4 w-full overflow-hidden rounded-full border-2 border-ink bg-cream",
        className
      )}
    >
      <div
        className={cn(
          "h-full transition-all duration-500",
          tone === "brand" ? "bg-brand" : "bg-sun"
        )}
        style={{ width: `${percent}%` }}
      />
    </div>
  );
}