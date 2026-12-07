import { PathNode } from "./PathNode";
import { getNodePosition, PATH_WIDTH, ROW_HEIGHT } from "@/lib/path";
import type { MapNode } from "@/types/game";
import { NodeLabel } from "./NodeLabel";

interface LevelPathProps {
  nodes: MapNode[];
}

export function LevelPath({ nodes }: LevelPathProps) {
  const height = nodes.length * ROW_HEIGHT;

  return (
    <div className="relative mx-auto" style={{ width: PATH_WIDTH, height }}>
      {/* 1. Lines, drawn first so they sit BEHIND the circles */}
      <svg
        className="absolute inset-0"
        width={PATH_WIDTH}
        height={height}
        aria-hidden="true"
      >
        {nodes.slice(1).map((node, i) => {
          const from = getNodePosition(i);     // previous circle
          const to = getNodePosition(i + 1);   // this circle
          const midY = (from.y + to.y) / 2;
          const d = `M ${from.x} ${from.y} C ${from.x} ${midY}, ${to.x} ${midY}, ${to.x} ${to.y}`;
          const isLocked = node.status === "locked";

          return (
            <path
              key={node.challengeId}
              d={d}
              fill="none"
              className="stroke-ink"
              strokeWidth={isLocked ? 4 : 5}
              strokeLinecap="round"
              strokeDasharray={isLocked ? "1 12" : undefined}
            />
          );
        })}
      </svg>

      {/* 2. Circles, on top of the lines */}
      {nodes.map((node, index) => {
        const { x, y } = getNodePosition(index);
        return (
          <div
            key={node.challengeId}
            className="absolute -translate-x-1/2 -translate-y-1/2"
            style={{ left: x, top: y }}
          >
            <PathNode node={node} />
            {node.status === "current" && (
              <NodeLabel node={node} side={x > PATH_WIDTH / 2 ? "left" : "right"} />
            )}
          </div>
        );
      })}
    </div>
  );
}