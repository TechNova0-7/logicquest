"use client";

import { Button } from "@/components/ui/Button";
import { Card } from "@/components/ui/Card";
import type { useAiTutor } from "@/hooks/useAiTutor";
import { TutorText } from "./TutorText";

type Tutor = ReturnType<typeof useAiTutor>;

// The light-blue "Py's Hint" panel from the mockup:
//   PY'S HINT · 1 of 3 · costs 10% XP   [Next hint] [Teach me]
// Usage on the question page:
//   const tutor = useAiTutor({ userId, challengeId, getCode: () => code });
//   <PyHintPanel tutor={tutor} lastError={runError} />
export function PyHintPanel({ tutor, lastError }: { tutor: Tutor; lastError?: string | null }) {
  const shown = tutor.hints.length;
  const latest = tutor.hints[shown - 1];

  return (
    <Card tone="soft" className="space-y-3">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <p className="font-bold uppercase tracking-wide">
          Py&apos;s Hint{shown > 0 && ` · ${shown} of ${tutor.maxHints}`}
        </p>
        <span className="rounded-full border-2 border-ink bg-paper px-2 py-0.5 text-xs font-bold">
          {tutor.hintsLeft > 0 ? `costs ${tutor.costPercent}% XP` : "no hints left"}
        </span>
      </div>

      {latest ? (
        <TutorText text={latest} />
      ) : (
        <p className="text-sm">Stuck? Py can nudge you in the right direction without giving the answer away.</p>
      )}

      {shown > 1 && (
        <details className="text-sm">
          <summary className="cursor-pointer font-bold">Earlier hints</summary>
          <div className="mt-2 space-y-3">
            {tutor.hints.slice(0, -1).map((h, i) => (
              <div key={i}>
                <p className="text-xs font-bold">Hint {i + 1}</p>
                <TutorText text={h} />
              </div>
            ))}
          </div>
        </details>
      )}

      {tutor.problem && <p className="text-sm font-bold text-danger">{tutor.problem}</p>}

      <div className="flex flex-wrap gap-2">
        <Button
          variant="primary"
          disabled={tutor.busy || tutor.hintsLeft <= 0}
          onClick={() => tutor.nextHint(lastError ?? undefined)}
        >
          {shown === 0 ? "Get a hint" : "Next hint"}
        </Button>
        <Button variant="white" disabled={tutor.busy} onClick={() => tutor.teach()}>
          Teach me
        </Button>
        {lastError && (
          <Button variant="pink" disabled={tutor.busy} onClick={() => tutor.explain(lastError)}>
            Explain my error
          </Button>
        )}
      </div>

      {tutor.busy && <p className="text-xs">Py is thinking…</p>}

      {tutor.errorHelp && (
        <Card className="space-y-1">
          <p className="text-xs font-bold uppercase">What went wrong</p>
          <TutorText text={tutor.errorHelp} />
        </Card>
      )}

      {tutor.lesson && (
        <Card className="space-y-2">
          <div className="flex items-center justify-between">
            <p className="text-xs font-bold uppercase">Teach me</p>
            <button type="button" className="text-xs font-bold underline" onClick={tutor.closeLesson}>
              close
            </button>
          </div>
          <TutorText text={tutor.lesson} />
        </Card>
      )}
    </Card>
  );
}
