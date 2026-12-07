"use client";

// Try the AI Tutor at http://localhost:3000/tutor-demo (backend must be running on :8000).
// Delete this page once the real question page uses <PyHintPanel />.

import { useState } from "react";
import { Card } from "@/components/ui/Card";
import { PyHintPanel, TutorChat, useAiTutor } from "@/features/ai-tutor";

const CHALLENGE_ID = 1002; // "Check if a number is even or odd."
const USER_ID = "demo-player"; // TODO(auth): the logged-in user

export default function TutorDemoPage() {
  const [code, setCode] = useState("n = int(input())\nif n / 2 == 0:\n    print('Even')\n");
  const [runError, setRunError] = useState("");
  const tutor = useAiTutor({ userId: USER_ID, challengeId: CHALLENGE_ID, getCode: () => code });

  return (
    <main className="mx-auto max-w-3xl space-y-4 p-6">
      <Card>
        <p className="text-xs font-bold uppercase">Challenge {CHALLENGE_ID}</p>
        <h1 className="text-2xl font-bold">Check if a number is even or odd.</h1>
      </Card>
      <textarea
        className="h-40 w-full rounded-card border-2 border-ink bg-editor p-3 font-mono text-sm text-paper"
        value={code}
        onChange={(e) => setCode(e.target.value)}
      />
      <input
        className="w-full rounded-xl border-2 border-ink px-3 py-2 text-sm"
        placeholder="Paste an error here to try 'Explain my error' (e.g. NameError: name 'x' is not defined)"
        value={runError}
        onChange={(e) => setRunError(e.target.value)}
      />
      <PyHintPanel tutor={tutor} lastError={runError || null} />
      <p className="text-sm">
        Hints used: <b>{tutor.hintsUsed}</b> (send this as <code>hints_used</code> with the submit)
      </p>
      <TutorChat challengeId={CHALLENGE_ID} userId={USER_ID} getCode={() => code} />
    </main>
  );
}
