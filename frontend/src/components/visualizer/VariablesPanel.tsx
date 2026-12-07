import { Badge } from "@/components/ui/Badge";
import { Card } from "@/components/ui/Card";
import { cn } from "@/lib/cn";

interface VariablesPanelProps {
  variables: Record<string, string>;
  previous?: Record<string, string>;
  changed?: string;
}

export function VariablesPanel({ variables, previous, changed }: VariablesPanelProps) {
  const entries = Object.entries(variables);

  return (
    <Card>
      <h2 className="sr-only">Variables</h2>

      {entries.length === 0 ? (
        <p className="text-sm">No variables yet.</p>
      ) : (
        <dl className="flex flex-wrap gap-x-8 gap-y-4">
          {entries.map(([name, value]) => {
            const isChanged = name === changed;
            const before = previous?.[name];

            return (
              <div key={name}>
                <dt className="flex h-6 items-center gap-2 font-mono text-sm font-bold">
                  {name}
                  {isChanged && <Badge tone="danger">Changed</Badge>}
                </dt>
                <dd className="mt-2">
                  <span className="flex gap-1" aria-label={`${name} equals ${value}`}>
                    {value.split("").map((char, i) => (
                      <span
                        key={i}
                        aria-hidden="true"
                        className={cn(
                          "flex h-10 w-9 items-center justify-center rounded-md border-2 border-ink bg-paper font-mono text-lg font-bold shadow-hard-sm",
                          isChanged && "bg-sun"
                        )}
                      >
                        {char}
                      </span>
                    ))}
                  </span>
                  {isChanged && before !== undefined && (
                    <span className="mt-1 block text-xs">was {before}</span>
                  )}
                </dd>
              </div>
            );
          })}
        </dl>
      )}
    </Card>
  );
}