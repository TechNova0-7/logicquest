import { Card } from "@/components/ui/Card";
import { Badge } from "@/components/ui/Badge";
import { cn } from "@/lib/cn";

interface CheckAndOutputProps {
  check?: string;
  output: string;
  expectedOutput: string;
  isFinished: boolean;
}

export function CheckAndOutput({ check, output, expectedOutput, isFinished }: CheckAndOutputProps) {
  // "121 > 0 → True"  →  condition = "121 > 0", result = "True"
  const [condition, result] = check ? check.split("→").map((part) => part.trim()) : [];
  const matches = output.trim() === expectedOutput.trim();

  return (
    <div className="grid gap-6 sm:grid-cols-2">
      {/* CHECK */}
      <Card>
        <p className="text-xs font-bold uppercase tracking-wide">Check</p>
        {check ? (
          <p className="mt-2 font-mono">
            {condition} <span aria-hidden="true">→</span>{" "}
            <span
              className={cn(
                "rounded px-1.5 font-bold",
                result === "True" ? "bg-success/15 text-success" : "bg-danger/15 text-danger"
              )}
            >
              {result}
            </span>
          </p>
        ) : (
          <p className="mt-2 font-mono">—</p>
        )}
      </Card>

      {/* OUTPUT */}
      <Card>
        <div className="flex items-center justify-between gap-2">
          <p className="text-xs font-bold uppercase tracking-wide">Output</p>
          {isFinished && (
            <Badge tone={matches ? "success" : "danger"}>{matches ? "Correct" : "Wrong"}</Badge>
          )}
        </div>
        <pre className="mt-2 whitespace-pre-wrap font-mono">
          {output ? output : <span className="text-ink/50">(nothing yet)</span>}
        </pre>
        <p className="mt-2 text-xs">
          Expected: <span className="font-mono font-bold">{expectedOutput}</span>
        </p>
      </Card>
    </div>
  );
}