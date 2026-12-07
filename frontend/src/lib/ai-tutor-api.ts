import type { ChatTurn, HintResponse, TutorStatus, TutorReply } from "@/types/ai-tutor";

// The browser only talks to OUR backend. The Gemini key stays on the server
// (backend/.env). Never put it in a NEXT_PUBLIC_ variable.
const API = process.env.NEXT_PUBLIC_API_URL ?? "http://localhost:8000";

async function call<T>(path: string, init?: RequestInit): Promise<T> {
  const res = await fetch(`${API}/ai-tutor${path}`, {
    ...init,
    headers: { "Content-Type": "application/json", ...init?.headers },
  });
  if (!res.ok) {
    // Backend sends friendly messages in `detail` (rate limit, no more hints, not configured)
    const detail = await res.json().then((b) => b?.detail).catch(() => null);
    throw new Error(typeof detail === "string" ? detail : `AI Tutor error ${res.status}`);
  }
  return res.json() as Promise<T>;
}

const post = <T>(path: string, body: unknown) =>
  call<T>(path, { method: "POST", body: JSON.stringify(body) });

// TODO(auth): userId comes from the logged-in user once login exists.

export const getTutorStatus = () => call<TutorStatus>("/status");

// "Py's Hint": the next hint (1 -> 2 -> 3). Each costs 10% XP.
export const getNextHint = (body: {
  challenge_id: number;
  user_id?: string;
  code?: string;
  error?: string;
}) => post<HintResponse>("/hint", body);

// Hints already opened for this question (after a page reload)
export const getHintsSoFar = (userId: string, challengeId: number) =>
  call<HintResponse>(`/users/${userId}/challenges/${challengeId}/hints`);

// "Teach me": the concept behind the question, or any concept ("for loops"). Free.
export const teachMe = (body: { challenge_id?: number; concept?: string; code?: string; user_id?: string }) =>
  post<TutorReply>("/teach", body);

// Explain a failed run's error / traceback in plain words
export const explainError = (body: { code: string; error: string; challenge_id?: number; user_id?: string }) =>
  post<TutorReply>("/explain-error", body);

// Free chat with Py about the current question
export const chatWithTutor = (body: {
  message: string;
  history: ChatTurn[];
  challenge_id?: number;
  code?: string;
  user_id?: string;
}) => post<TutorReply>("/chat", body);
