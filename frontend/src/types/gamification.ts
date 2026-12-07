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
  streak: StreakInfo;
  achievements_earned: number;
  achievements_total: number;
}
