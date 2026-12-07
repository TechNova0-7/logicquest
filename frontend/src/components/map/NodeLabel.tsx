import { cn } from "@/lib/cn";
import type { MapNode } from "@/types/game";

interface NodeLabelProps {
  node: MapNode;
  side: "left" | "right";
}

export function NodeLabel({ node, side }: NodeLabelProps) {
  return (
    <div
      aria-hidden="true"
      className={cn(
        "absolute top-1/2 w-36 -translate-y-1/2 rounded-xl border-2 border-ink bg-paper px-3 py-2 shadow-hard-sm",
        side === "left" ? "right-full mr-3" : "left-full ml-3"
      )}
    >
      <p className="text-[10px] font-bold uppercase tracking-wide">
        Question {node.order} · +{node.xpReward} XP
      </p>
      <p className="text-sm font-bold leading-tight">{node.title}</p>
    </div>
  );
}