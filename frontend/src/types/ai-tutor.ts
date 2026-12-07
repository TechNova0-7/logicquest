// Shapes returned by the backend /ai-tutor endpoints.

export interface HintResponse {
  hint_number: number;      // 1..max_hints (0 = none opened yet)
  max_hints: number;        // 3
  hints_used: number;       // send as `hints_used` with the submit (gamification)
  hints_left: number;
  xp_cost_percent: number;  // 10: each hint costs 10% of the question's XP
  text: string | null;      // the new hint (null when just reading hints so far)
  hints: string[];          // every hint opened so far, in order
}

export interface TutorReply {
  text: string;
}

export interface ChatTurn {
  role: "user" | "tutor";
  content: string;
}

export interface TutorStatus {
  configured: boolean;
  model: string;
  max_hints: number;
}
