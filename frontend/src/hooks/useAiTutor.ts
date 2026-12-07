"use client";

import { useCallback, useEffect, useState } from "react";
import { explainError, getHintsSoFar, getNextHint, teachMe } from "@/lib/ai-tutor-api";

// Everything the question page needs from Py:
//   const tutor = useAiTutor({ userId, challengeId, getCode: () => code });
//   tutor.nextHint(), tutor.teach(), tutor.explain(errorText)
//   submitCode({ ..., hints_used: tutor.hintsUsed })   // gamification charges 10% XP per hint
export function useAiTutor(opts: {
  userId?: string | null;
  challengeId: number;
  getCode?: () => string;
}) {
  const { userId, challengeId, getCode } = opts;
  const [hints, setHints] = useState<string[]>([]);
  const [maxHints, setMaxHints] = useState(3);
  const [costPercent, setCostPercent] = useState(10);
  const [lesson, setLesson] = useState<string | null>(null);
  const [errorHelp, setErrorHelp] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [problem, setProblem] = useState<string | null>(null);

  // Reload hints already opened on this question
  useEffect(() => {
    if (!userId) return;
    let cancelled = false;
    getHintsSoFar(userId, challengeId)
      .then((r) => {
        if (cancelled) return;
        setHints(r.hints);
        setMaxHints(r.max_hints);
        setCostPercent(r.xp_cost_percent);
      })
      .catch(() => {});
    return () => {
      cancelled = true;
    };
  }, [userId, challengeId]);

  const run = useCallback(async (fn: () => Promise<void>) => {
    setBusy(true);
    setProblem(null);
    try {
      await fn();
    } catch (e) {
      setProblem(e instanceof Error ? e.message : "Py could not answer right now.");
    } finally {
      setBusy(false);
    }
  }, []);

  const nextHint = useCallback(
    (errorText?: string) =>
      run(async () => {
        const r = await getNextHint({
          challenge_id: challengeId,
          user_id: userId ?? undefined,
          code: getCode?.(),
          error: errorText,
        });
        setHints(r.hints);
        setMaxHints(r.max_hints);
        setCostPercent(r.xp_cost_percent);
      }),
    [run, challengeId, userId, getCode]
  );

  const teach = useCallback(
    (concept?: string) =>
      run(async () => {
        const r = await teachMe({
          challenge_id: challengeId,
          concept,
          code: getCode?.(),
          user_id: userId ?? undefined,
        });
        setLesson(r.text);
      }),
    [run, challengeId, userId, getCode]
  );

  const explain = useCallback(
    (errorText: string) =>
      run(async () => {
        const r = await explainError({
          code: getCode?.() ?? "",
          error: errorText,
          challenge_id: challengeId,
          user_id: userId ?? undefined,
        });
        setErrorHelp(r.text);
      }),
    [run, challengeId, userId, getCode]
  );

  return {
    hints,
    hintsUsed: hints.length,
    maxHints,
    costPercent,
    hintsLeft: maxHints - hints.length,
    lesson,
    errorHelp,
    busy,
    problem,
    nextHint,
    teach,
    explain,
    closeLesson: () => setLesson(null),
  };
}
