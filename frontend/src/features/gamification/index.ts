// Everything gamification in one import:
//   import { useGamification, RewardSummary, StreakChip, submitCode } from "@/features/gamification";

export * from "@/components/game";
export * from "@/lib/gamification-api";
export { useGamification } from "@/hooks/useGamification";
export * from "@/lib/unlocking";
export { mockAchievements, mockRewards } from "@/data/mock-achievements";
export type * from "@/types/gamification";
