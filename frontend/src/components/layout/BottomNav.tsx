"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { Map as MapIcon, Code, Award, User } from "lucide-react";
import { cn } from "@/lib/cn";

const navItems = [
  { href: "/map", label: "Map", icon: MapIcon },
  { href: "/practice", label: "Practice", icon: Code },
  { href: "/badges", label: "Badges", icon: Award },
  { href: "/me", label: "Me", icon: User },
];

export function BottomNav() {
  const pathname = usePathname(); // the current URL, e.g. "/map"

  return (
    <nav className="fixed inset-x-0 bottom-0 z-10 border-t-2 border-ink bg-paper">
      <ul className="mx-auto grid max-w-5xl grid-cols-4 divide-x-2 divide-ink">
        {navItems.map((item) => {
          const isActive =
            pathname === item.href || pathname.startsWith(item.href + "/");
          const Icon = item.icon;

          return (
            <li key={item.href}>
              <Link
                href={item.href}
                aria-current={isActive ? "page" : undefined}
                className={cn(
                  "flex flex-col items-center gap-1 py-3 text-xs font-bold uppercase tracking-wide transition",
                  isActive ? "bg-sun" : "hover:bg-cream"
                )}
              >
                <Icon className="h-5 w-5" aria-hidden="true" />
                {item.label}
              </Link>
            </li>
          );
        })}
      </ul>
    </nav>
  );
}