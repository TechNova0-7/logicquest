// Shapes returned by the backend's /gamification endpoints.

export type AchievementKind =
  | "level" | "phase" | "completion" | "mythic" | "milestone"
  | "combo" | "comeback" | "streak" | "gag" | "secret";

export type Tier = "bronze" | "silver" | "gold" | "platinum" | "mythic";

export interface Achievement {
  code: string;            // "p2_l3_flawless"
  name: string;            // "???" while a hidden one is not earned
  description: string;     // the rule, or a teasing hint while hidden
  kind: AchievementKind;
  tier: Tier;              // decides the trophy colour
  hidden: boolean;
  tease: string;
  scope: string | null;    // "p2_l3" for level badges, "p2" for phase badges
  earned?: boolean;
  earned_at?: string | null;
}

export interface StreakInfo {
  current_days: number;
  longest_days: number;
  freezes: number;
  freezes_max?: number;
  done_today?: boolean;      // false = "solve 1 today to keep your streak"
  // present right after a solve:
  extended?: boolean;
  freeze_earned?: boolean;
  freezes_used?: number;
  reset?: boolean;
}

// Comes back inside the submit response as `rewards`
export interface Rewards {
  passed: boolean;
  first_solve: boolean;
  stars: 0 | 1 | 2 | 3;
  xp_gained: number;
  total_xp: number;
  player_level: number;
  streak: StreakInfo | null;
  new_achievements: Achievement[];
  unlocked_levels: UnlockedLevel[];   // levels this solve just opened ("Level 3 unlocked!")
}

// ----- Level unlocking / world map -----

export type NodeStatus = "done" | "current" | "locked";

export interface MapNode {
  challenge_id: number;
  order: number;          // question 1..10 inside the level
  status: NodeStatus;
  stars: number;          // 0-3
}

export interface MapLevel {
  level_id: number;
  phase_id: number;
  phase_number: number;
  phase_title: string;
  number: number;                    // level number inside the phase
  title: string;
  unlocked: boolean;
  solved: number;                    // "2 of 10 done"
  total: number;
  solve_to_unlock_next: number;      // "solve 7 to open Level 3"
  remaining_to_unlock_next: number;
  stars: number;
  max_stars: number;
  nodes: MapNode[];
}

export interface UnlockedLevel {
  level_id: number;
  phase_number: number;
  number: number;
  title: string;
  phase_title: string;
}

export interface Profile {
  user_id: string;
  total_xp: number;
  player_level: number;
  xp_into_level: number;
  xp_per_level: number;
  solved: number;
  total_questions: number;
  stars: number;
  max_stars: number;
  first_try_combo: number;
  levels_unlocked: number;
  levels_total: number;
  streak: StreakInfo;
  achievements_earned: number;
  achievements_total: number;
}
