import Link from "next/link";
import { Badge } from "@/components/ui/Badge";
import type { User } from "@/types/game";

interface TopBarProps {
  user: User;
}

export function TopBar({ user }: TopBarProps) {
  return (
    <header className="sticky top-0 z-20 h-16 border-b-2 border-ink bg-paper">
      <div className="flex h-full items-center justify-between gap-2 px-3 md:px-8">
        {/* Logo: clicking it goes to the dashboard */}
        <Link href="/" className="flex shrink-0 items-center gap-2 text-sm font-bold tracking-tight md:text-base">
          <span className="flex h-8 w-8 items-center justify-center rounded-lg border-2 border-ink bg-brand text-paper">
            <svg
              viewBox="0 0 24 24"
              className="h-5 w-5"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
              strokeLinecap="round"
              aria-hidden="true"
            >
              <line x1="12" y1="2" x2="12" y2="5" />
              <rect x="4" y="5" width="16" height="14" rx="4" />
              <circle cx="9" cy="11" r="1" fill="currentColor" />
              <circle cx="15" cy="11" r="1" fill="currentColor" />
              <path d="M9 15c1.5 1.2 4.5 1.2 6 0" />
            </svg>
          </span>
          LOGICQUEST
        </Link>

        {/* XP and streak */}
        <div className="flex shrink-0 gap-1.5 md:gap-2">
          <Badge tone="sun" className="md:text-sm">
            ★ {user.xp.toLocaleString()}
          </Badge>
          <Badge className="md:text-sm">{user.streakDays} days</Badge>
        </div>
      </div>
    </header>
  );
}