"use client";

import { useState } from "react";
import { EditorPanel } from "./EditorPanel";
import { TestResultsPanel } from "./TestResultsPanel";
import { HintPanel } from "./HintPanel";
import { mockPassingResult, mockSubmissionResult } from "@/data/mock-challenges";
import type { Challenge, SubmissionResult } from "@/types/challenge";

interface ChallengeWorkspaceProps {
  challenge: Challenge;
}

export function ChallengeWorkspace({ challenge }: ChallengeWorkspaceProps) {
  const [result, setResult] = useState<SubmissionResult | null>(null);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [hintsUsed, setHintsUsed] = useState(0);

  function handleNextHint() {
    setHintsUsed((n) => Math.min(n + 1, challenge.hints.length));
  }

  async function handleSubmit(code: string) {
    setIsSubmitting(true);
    setResult(null);

    // Pretend to call the backend. Replaced with a real API call later.
    console.log("Submitting:", code);
    await new Promise((resolve) => setTimeout(resolve, 800));

    // TEMPORARY: stands in for the Python Execution Engine
    const looksFixed = code.includes("original");
    setResult(looksFixed ? mockPassingResult : mockSubmissionResult);

    setIsSubmitting(false);
  }

  return (
    <div className="space-y-6">
      <EditorPanel
        starterCode={challenge.starterCode}
        defaultInput={challenge.examples[0]?.input ?? ""}
        onSubmit={handleSubmit}
        isSubmitting={isSubmitting}
      />
      <div className="grid gap-6 md:grid-cols-2">
        <TestResultsPanel result={result} hintsUsed={hintsUsed} />
        <HintPanel
          hints={challenge.hints}
          hintsUsed={hintsUsed}
          costPercent={challenge.hintCostPercent}
          onNextHint={handleNextHint}
        />
      </div>
    </div>
  );
}