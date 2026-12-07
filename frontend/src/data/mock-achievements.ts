import type { Achievement, Rewards } from "@/types/gamification";

// Shown when the backend isn't running, so the page still works for design work.
export const mockAchievements: Achievement[] = [
  { code: "p1_l1_clear", name: "If You Say So", description: "Solve every question in Phase 1 Level 1 (Simple Conditions).", kind: "level", tier: "bronze", hidden: false, tease: "", scope: "p1_l1", earned: true, earned_at: "2026-12-05T10:00:00Z" },
  { code: "p1_l1_nohints", name: "If You Say So: No Hints Needed", description: "Clear Phase 1 Level 1 (Simple Conditions) without opening a single hint.", kind: "level", tier: "silver", hidden: false, tease: "", scope: "p1_l1", earned: true, earned_at: "2026-12-05T10:00:00Z" },
  { code: "p1_l1_flawless", name: "If You Say So: Flawless", description: "Get 3 stars on every question in Phase 1 Level 1 (Simple Conditions).", kind: "level", tier: "gold", hidden: false, tease: "", scope: "p1_l1", earned: false, earned_at: null },
  { code: "p1_clear", name: "Decision Fatigue Survivor", description: "Solve every question in Phase 1 (Conditional Thinking).", kind: "phase", tier: "silver", hidden: false, tease: "", scope: "p1", earned: false, earned_at: null },
  { code: "go_touch_grass", name: "Go Touch Grass", description: "Solve every question in LogicQuest.", kind: "completion", tier: "platinum", hidden: false, tease: "", scope: null, earned: false, earned_at: null },
  { code: "legend_of_zero_bugs", name: "The Legend of Zero Bugs", description: "Every question solved with 3 stars and no hints: every level, phase and completion badge at its best.", kind: "mythic", tier: "mythic", hidden: false, tease: "", scope: null, earned: false, earned_at: null },
  { code: "solved_1", name: "Hello, World!", description: "Solve 1 question.", kind: "milestone", tier: "bronze", hidden: false, tease: "", scope: null, earned: true, earned_at: "2026-12-01T09:00:00Z" },
  { code: "bug_hunter", name: "Bug Hunter", description: "Pass right after a failed submit.", kind: "milestone", tier: "bronze", hidden: false, tease: "", scope: null, earned: true, earned_at: "2026-12-06T18:00:00Z" },
  { code: "combo_3", name: "Hat Trick", description: "3 first-try solves in a row.", kind: "combo", tier: "bronze", hidden: false, tease: "", scope: null, earned: true, earned_at: "2026-12-02T09:00:00Z" },
  { code: "comeback_5", name: "Never Gonna Give You Up", description: "Solve a question after 5+ failed submits.", kind: "comeback", tier: "bronze", hidden: false, tease: "", scope: null, earned: false, earned_at: null },
  { code: "streak_7", name: "One Whole Week!", description: "Keep a 7-day streak.", kind: "streak", tier: "bronze", hidden: false, tease: "", scope: null, earned: false, earned_at: null },
  { code: "gag_night_owl", name: "???", description: "The bugs come out at night.", kind: "gag", tier: "bronze", hidden: true, tease: "The bugs come out at night.", scope: null, earned: false, earned_at: null },
  { code: "gag_stubborn", name: "Stubborn Coder", description: "Failed the same question 5 times in a row. Refusing to quit, or refusing to read the error?", kind: "gag", tier: "bronze", hidden: true, tease: "If at first you don't succeed...", scope: null, earned: true, earned_at: "2026-12-06T17:50:00Z" },
  { code: "secret_42", name: "???", description: "Don't panic.", kind: "secret", tier: "silver", hidden: true, tease: "Don't panic.", scope: null, earned: false, earned_at: null },
];

// What the "Solved!" screen gets after a submit (matches the mockup)
export const mockRewards: Rewards = {
  passed: true,
  first_solve: true,
  stars: 2,
  xp_gained: 13,
  total_xp: 1253,
  player_level: 7,
  streak: { current_days: 7, longest_days: 7, freezes: 1, extended: true, freeze_earned: true, freezes_used: 0, reset: false },
  new_achievements: [mockAchievements[7]],
  unlocked_levels: [],
};
