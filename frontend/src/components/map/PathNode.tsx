import Link from "next/link";
import { Check, Play, Lock } from "lucide-react";
import { cn } from "@/lib/cn";
import type { MapNode } from "@/types/game";

interface PathNodeProps {
  node: MapNode;
}

const circleBase =
  "flex items-center justify-center rounded-full border-2 border-ink shadow-hard transition";

export function PathNode({ node }: PathNodeProps) {
  // Locked: just a circle, not a link
  if (node.status === "locked") {
    return (
      <div
        aria-label={`Question ${node.order}: locked`}
        className={cn(circleBase, "h-14 w-14 bg-cream")}
      >
        <Lock className="h-5 w-5" aria-hidden="true" />
      </div>
    );
  }

  const isCurrent = node.status === "current";

  return (
    <div className="relative">
      <Link
        href={`/challenge/${node.challengeId}`}
        aria-label={`Question ${node.order}: ${node.title}`}
        className={cn(
          circleBase,
          "active:translate-x-1 active:translate-y-1 active:shadow-none",
          isCurrent ? "h-24 w-24 bg-hot" : "h-16 w-16 bg-brand text-paper"
        )}
      >
        {isCurrent ? (
          <Play className="ml-1 h-9 w-9 fill-ink" aria-hidden="true" />
        ) : (
          <Check className="h-8 w-8" strokeWidth={3} aria-hidden="true" />
        )}
      </Link>

      {/* Stars under finished questions */}
      {node.status === "done" && (
        <span className="absolute left-1/2 top-full mt-2 -translate-x-1/2 whitespace-nowrap rounded-md border-2 border-ink bg-paper px-1.5 text-xs leading-tight">
          {"★".repeat(node.stars)}
          {"☆".repeat(3 - node.stars)}
        </span>
      )}
    </div>
  );
}