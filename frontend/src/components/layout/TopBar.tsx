import Link from "next/link";
import { Badge } from "@/components/ui/Badge";
import type { User } from "@/types/game";

interface TopBarProps {
  user: User;
}

export function TopBar({ user }: TopBarProps) {
  return (
    <header className="sticky top-0 z-10 border-b-2 border-ink bg-paper">
      <div className="mx-auto flex max-w-5xl items-center justify-between px-4 py-3">
        {/* Logo: clicking it goes to the dashboard */}
        <Link href="/" className="flex items-center gap-2 font-bold tracking-tight">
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
        <div className="flex gap-2">
          <Badge tone="sun" className="text-sm">
            ★ {user.xp.toLocaleString()}
          </Badge>
          <Badge className="text-sm">{user.streakDays} days</Badge>
        </div>
      </div>
    </header>
  );
}