"use client";

import { useCallback, useEffect, useState } from "react";
import { getAchievements, getProfile } from "@/lib/gamification-api";
import type { Achievement, Profile } from "@/types/gamification";

// One hook for the header, profile and Achievements page.
//   const { profile, achievements, loading, error, refresh } = useGamification(userId);
// Call refresh() after a submit so XP, streak and badges update.
export function useGamification(userId: string | null | undefined) {
  const [profile, setProfile] = useState<Profile | null>(null);
  const [achievements, setAchievements] = useState<Achievement[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [version, setVersion] = useState(0);         // bump to reload
  const [loadedVersion, setLoadedVersion] = useState(-1);

  useEffect(() => {
    if (!userId) return;
    let cancelled = false;
    Promise.all([getProfile(userId), getAchievements(userId)])
      .then(([p, a]) => {
        if (cancelled) return;
        setProfile(p);
        setAchievements(a);
        setError(null);
      })
      .catch((e: unknown) => {
        if (!cancelled) setError(e instanceof Error ? e.message : "Could not load gamification data");
      })
      .finally(() => {
        if (!cancelled) setLoadedVersion(version);
      });
    return () => {
      cancelled = true;
    };
  }, [userId, version]);

  const refresh = useCallback(() => setVersion((v) => v + 1), []);
  const loading = Boolean(userId) && loadedVersion !== version;

  return { profile, achievements, loading, error, refresh };
}
