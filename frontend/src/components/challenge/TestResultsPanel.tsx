import Link from "next/link";
import { Check, X } from "lucide-react";
import { Card } from "@/components/ui/Card";
import { Badge } from "@/components/ui/Badge";
import { buttonClasses } from "@/components/ui/Button";
import { cn } from "@/lib/cn";
import type { SubmissionResult } from "@/types/challenge";

interface TestResultsPanelProps {
  result: SubmissionResult | null;
  hintsUsed: number;
}

export function TestResultsPanel({ result, hintsUsed }: TestResultsPanelProps) {
  // Nothing submitted yet
  if (!result) {
    return (
      <Card>
        <p className="font-bold">Tests</p>
        <p className="mt-1 text-sm">Press Submit to check your code against all tests.</p>
      </Card>
    );
  }

  const total = result.results.length;
  const passed = result.results.filter((r) => r.passed).length;
  const allPassed = passed === total;

  // The first failed test we're allowed to show details for
  const failIndex = result.results.findIndex((r) => !r.passed && !r.hidden);
  const failed = failIndex >= 0 ? result.results[failIndex] : undefined;

  return (
    <Card>
      <div className="flex items-center justify-between gap-2">
        <p className="text-xl font-bold">
          {passed} / {total} PASSED
        </p>
        <Badge tone={allPassed ? "success" : "danger"}>
          {allPassed ? "All passed" : "Not yet"}
        </Badge>
      </div>

      {/* One box per test */}
      <ul className="mt-3 flex flex-wrap gap-2">
        {result.results.map((test, index) => (
          <li
            key={test.id}
            aria-label={`Test ${index + 1}: ${test.passed ? "passed" : "failed"}`}
            className={cn(
              "flex h-10 w-10 items-center justify-center rounded-lg border-2 border-ink text-paper shadow-hard-sm",
              test.passed ? "bg-success" : "bg-danger"
            )}
          >
            {test.passed ? (
              <Check className="h-5 w-5" strokeWidth={3} aria-hidden="true" />
            ) : (
              <X className="h-5 w-5" strokeWidth={3} aria-hidden="true" />
            )}
          </li>
        ))}
      </ul>

      {/* Details of the first visible failure */}
      {failed && (
        <dl className="mt-4 grid grid-cols-[auto_1fr] gap-x-3 gap-y-1 text-sm">
          <dt className="font-bold">Test {failIndex + 1}</dt>
          <dd className="font-mono">input {failed.input}</dd>
          <dt className="font-bold">Expected</dt>
          <dd className="font-mono">{failed.expectedOutput}</dd>
          <dt className="font-bold">You printed</dt>
          <dd>
            <span className="rounded bg-danger/15 px-1.5 font-mono text-danger">
              {failed.actualOutput}
            </span>
          </dd>
        </dl>
      )}

      {/* Next step: claim the reward, or go find the bug */}
      {allPassed ? (
        <Link
          href={`/challenge/${result.challengeId}/solved?hints=${hintsUsed}`}
          className={buttonClasses("pink", "mt-4 w-full")}
        >
          Claim reward →
        </Link>
      ) : (
        <Link
          href={`/challenge/${result.challengeId}/run`}
          className={buttonClasses("primary", "mt-4 w-full")}
        >
          See my code run
        </Link>
      )}
    </Card>
  );
}