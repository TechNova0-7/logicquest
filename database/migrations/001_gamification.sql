-- LogicQuest gamification tables (stars, XP, streaks, achievements)
-- Run after logicquest_backup.sql:
--   psql -U postgres -d logicquest_db -f database/migrations/001_gamification.sql
--
-- user_id is TEXT so it works with any login system (Supabase auth uses a UUID
-- string). The list of achievements lives in code
-- (backend/app/gamification/catalog.py); this database only stores which ones
-- each player earned, by code.

BEGIN;

-- One row per player per question
CREATE TABLE IF NOT EXISTS public.user_challenge_progress (
    user_id               TEXT        NOT NULL,
    challenge_id          INTEGER     NOT NULL REFERENCES public.challenges(challenge_id) ON DELETE CASCADE,
    attempts              INTEGER     NOT NULL DEFAULT 0,
    failed_attempts       INTEGER     NOT NULL DEFAULT 0,   -- before first pass; decides stars
    consecutive_fails     INTEGER     NOT NULL DEFAULT 0,
    timeouts              INTEGER     NOT NULL DEFAULT 0,
    hints_used            INTEGER     NOT NULL DEFAULT 0,
    solved                BOOLEAN     NOT NULL DEFAULT FALSE,
    solved_without_hints  BOOLEAN     NOT NULL DEFAULT FALSE,
    stars                 SMALLINT    NOT NULL DEFAULT 0 CHECK (stars BETWEEN 0 AND 3),
    xp_earned             INTEGER     NOT NULL DEFAULT 0,
    first_opened_at       TIMESTAMPTZ,
    solved_at             TIMESTAMPTZ,
    PRIMARY KEY (user_id, challenge_id)
);

-- Every XP change, so totals can be recalculated
CREATE TABLE IF NOT EXISTS public.xp_events (
    xp_event_id   BIGSERIAL   PRIMARY KEY,
    user_id       TEXT        NOT NULL,
    amount        INTEGER     NOT NULL,
    reason        VARCHAR(50) NOT NULL,          -- e.g. challenge_solved
    challenge_id  INTEGER     REFERENCES public.challenges(challenge_id) ON DELETE SET NULL,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS xp_events_user_idx ON public.xp_events (user_id);

-- Daily streak + streak freezes
CREATE TABLE IF NOT EXISTS public.user_streaks (
    user_id             TEXT     PRIMARY KEY,
    current_days        INTEGER  NOT NULL DEFAULT 0,
    longest_days        INTEGER  NOT NULL DEFAULT 0,
    last_active_date    DATE,                    -- player's local date
    freezes             SMALLINT NOT NULL DEFAULT 0,
    freezes_used_total  INTEGER  NOT NULL DEFAULT 0
);

-- Counters for combos and secret achievements
CREATE TABLE IF NOT EXISTS public.user_gamification_stats (
    user_id             TEXT    PRIMARY KEY,
    first_try_run       INTEGER NOT NULL DEFAULT 0,
    best_first_try_run  INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS public.user_daily_solves (
    user_id     TEXT    NOT NULL,
    solve_date  DATE    NOT NULL,                -- player's local date
    solves      INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY (user_id, solve_date)
);

-- Achievements each player has earned
CREATE TABLE IF NOT EXISTS public.user_achievements (
    user_id           TEXT        NOT NULL,
    achievement_code  VARCHAR(60) NOT NULL,      -- matches a code in catalog.py
    earned_at         TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (user_id, achievement_code)
);

COMMIT;
