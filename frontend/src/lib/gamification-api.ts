import type { Achievement, MapLevel, Profile, Rewards } from "@/types/gamification";

// Set NEXT_PUBLIC_API_URL in frontend/.env.local if the backend runs elsewhere.
const API = process.env.NEXT_PUBLIC_API_URL ?? "http://localhost:8000";

async function call<T>(path: string, init?: RequestInit): Promise<T> {
  const res = await fetch(`${API}${path}`, {
    ...init,
    headers: { "Content-Type": "application/json", ...init?.headers },
  });
  if (!res.ok) throw new Error(`${res.status} ${path}`);
  return res.json() as Promise<T>;
}

// TODO(auth): userId comes from the logged-in user once login exists.

export const getProfile = (userId: string) =>
  call<Profile>(`/gamification/users/${userId}/profile?today=${localTimeWithOffset().slice(0, 10)}`);

export const getAchievements = (userId: string) =>
  call<Achievement[]>(`/gamification/users/${userId}/achievements`);

export const getProgress = (userId: string) =>
  call<{ challenge_id: number; solved: boolean; stars: number }[]>(
    `/gamification/users/${userId}/progress`
  );

// World map: every level with unlocked/locked and each question's done/current/locked
export const getWorldMap = (userId: string) =>
  call<MapLevel[]>(`/gamification/users/${userId}/map`);

// Ask the server if one question is open (e.g. before showing the editor)
export const isChallengeUnlocked = (userId: string, challengeId: number) =>
  call<{ challenge_id: number; unlocked: boolean }>(
    `/gamification/users/${userId}/challenges/${challengeId}/unlocked`
  );

// Call when a question page opens (starts the timer for the time-based gags)
export const openChallenge = (userId: string, challengeId: number) =>
  call(`/gamification/users/${userId}/challenges/${challengeId}/open`, { method: "POST" });

// Your local time with UTC offset, e.g. 2026-12-07T21:15:00+05:30
// Send it as `client_time` with every submit so streak days follow the player's clock.
export function localTimeWithOffset(d = new Date()): string {
  const off = -d.getTimezoneOffset();
  const sign = off >= 0 ? "+" : "-";
  const pad = (n: number) => String(Math.floor(Math.abs(n))).padStart(2, "0");
  const local = new Date(d.getTime() + off * 60_000).toISOString().slice(0, 19);
  return `${local}${sign}${pad(off / 60)}:${pad(off % 60)}`;
}

// Submit code; the response carries `rewards` when user_id is sent.
export const submitCode = (body: {
  challenge_id: number;
  code: string;
  user_id: string;
  hints_used: number;
}) =>
  call<{ passed: boolean; rewards?: Rewards }>(`/submissions`, {
    method: "POST",
    body: JSON.stringify({ ...body, client_time: localTimeWithOffset() }),
  });
