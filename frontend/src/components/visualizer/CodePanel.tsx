import { cn } from "@/lib/cn";

interface CodePanelProps {
  code: string;
  currentLine: number;
}

export function CodePanel({ code, currentLine }: CodePanelProps) {
  const lines = code.trimEnd().split("\n");

  return (
    <div className="overflow-x-auto rounded-card border-2 border-ink bg-editor py-3 shadow-hard">
      <ol className="font-mono text-sm text-paper [font-variant-ligatures:none]">
        {lines.map((text, index) => {
          const lineNumber = index + 1;
          const isCurrent = lineNumber === currentLine;

          return (
            <li
              key={lineNumber}
              aria-current={isCurrent ? "step" : undefined}
              className={cn("flex items-center gap-4 px-4 py-1", isCurrent && "bg-sun/15")}
            >
              <span
                className={cn(
                  "w-6 shrink-0 text-right text-paper/40",
                  isCurrent && "font-bold text-sun"
                )}
              >
                {lineNumber}
              </span>
              <code className="flex-1 whitespace-pre">{text}</code>
              {isCurrent && (
                <span className="rounded bg-sun px-1.5 text-[10px] font-bold text-ink">NOW</span>
              )}
            </li>
          );
        })}
      </ol>
    </div>
  );
}