import type { MapLevel, MapNode } from "@/types/gamification";

// Small helpers for the world map. Data comes from getWorldMap(userId).

export function isLevelUnlocked(map: MapLevel[], levelId: number): boolean {
  return map.find((lv) => lv.level_id === levelId)?.unlocked ?? false;
}

export function isQuestionUnlocked(map: MapLevel[], challengeId: number): boolean {
  const node = findNode(map, challengeId);
  return node !== undefined && node.status !== "locked";
}

export function findNode(map: MapLevel[], challengeId: number): MapNode | undefined {
  for (const lv of map) {
    const node = lv.nodes.find((n) => n.challenge_id === challengeId);
    if (node) return node;
  }
  return undefined;
}

// The level the player should continue: the first open level with a "current" question
export function currentLevel(map: MapLevel[]): MapLevel | undefined {
  return map.find((lv) => lv.unlocked && lv.nodes.some((n) => n.status === "current")) ??
    [...map].reverse().find((lv) => lv.unlocked);
}

// "2 of 10 done · solve 7 to open Level 3" (as in the mockup)
export function unlockText(map: MapLevel[], level: MapLevel): string {
  const i = map.findIndex((lv) => lv.level_id === level.level_id);
  const next = map[i + 1];
  const done = `${level.solved} of ${level.total} done`;
  if (!next) return done;
  if (next.unlocked) return `${done} · Level ${next.number} open`;
  return `${done} · solve ${level.solve_to_unlock_next} to open Level ${next.number}`;
}
