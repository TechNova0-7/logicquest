import type { Stars } from "@/types/game";

export interface Reward {
  baseXp: number;       // what the challenge is worth, e.g. 15
  hintPenalty: number;  // XP taken off for hints, e.g. 2
  xpEarned: number;     // what the student gets, e.g. 13
  stars: Stars;         // 1, 2 or 3
}

export function calculateReward(
  baseXp: number,
  hintsUsed: number,
  hintCostPercent: number
): Reward {
  const penaltyPerHint = Math.round((baseXp * hintCostPercent) / 100);
  // Never take away more XP than the challenge is worth
  const hintPenalty = Math.min(baseXp, penaltyPerHint * hintsUsed);
  const stars = Math.max(1, 3 - hintsUsed) as Stars;

  return {
    baseXp,
    hintPenalty,
    xpEarned: baseXp - hintPenalty,
    stars,
  };
}