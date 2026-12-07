"use client";

import { useState } from "react";
import { Button } from "@/components/ui/Button";
import { Card } from "@/components/ui/Card";
import { chatWithTutor } from "@/lib/ai-tutor-api";
import type { ChatTurn } from "@/types/ai-tutor";
import { TutorText } from "./TutorText";

// "Ask Py" chat box for the question page (optional; the hint panel works without it).
export function TutorChat({
  challengeId,
  userId,
  getCode,
}: {
  challengeId?: number;
  userId?: string;
  getCode?: () => string;
}) {
  const [history, setHistory] = useState<ChatTurn[]>([]);
  const [message, setMessage] = useState("");
  const [busy, setBusy] = useState(false);
  const [problem, setProblem] = useState<string | null>(null);

  async function send() {
    const text = message.trim();
    if (!text || busy) return;
    setBusy(true);
    setProblem(null);
    try {
      const r = await chatWithTutor({ message: text, history, challenge_id: challengeId, code: getCode?.(), user_id: userId });
      setHistory((h) => [...h, { role: "user", content: text }, { role: "tutor", content: r.text }]);
      setMessage("");
    } catch (e) {
      setProblem(e instanceof Error ? e.message : "Py could not answer right now.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <Card className="space-y-3">
      <p className="font-bold uppercase">Ask Py</p>
      <div className="max-h-80 space-y-3 overflow-y-auto">
        {history.map((t, i) => (
          <div key={i} className={t.role === "user" ? "text-right" : ""}>
            <div className={`inline-block max-w-[90%] rounded-xl border-2 border-ink p-2 text-left ${t.role === "user" ? "bg-sun" : "bg-brand-soft"}`}>
              <TutorText text={t.content} />
            </div>
          </div>
        ))}
      </div>
      {problem && <p className="text-sm font-bold text-danger">{problem}</p>}
      <form
        className="flex gap-2"
        onSubmit={(e) => {
          e.preventDefault();
          void send();
        }}
      >
        <input
          className="flex-1 rounded-xl border-2 border-ink px-3 py-2"
          placeholder="Why does my loop never stop?"
          maxLength={1000}
          value={message}
          onChange={(e) => setMessage(e.target.value)}
        />
        <Button type="submit" disabled={busy || !message.trim()}>
          {busy ? "…" : "Send"}
        </Button>
      </form>
    </Card>
  );
}
