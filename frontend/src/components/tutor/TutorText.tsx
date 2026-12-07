import { Fragment } from "react";

// Tiny renderer for Py's answers: ```code blocks```, `inline code`, **bold** and line breaks.
// (No markdown library needed; swap in react-markdown later if you like.)
export function TutorText({ text }: { text: string }) {
  const parts = text.split(/```[a-z]*\n?([\s\S]*?)```/g);
  return (
    <div className="space-y-2 text-sm leading-relaxed">
      {parts.map((part, i) =>
        i % 2 === 1 ? (
          <pre key={i} className="overflow-x-auto rounded-lg bg-editor p-3 font-mono text-xs text-paper">
            {part.trimEnd()}
          </pre>
        ) : (
          <p key={i} className="whitespace-pre-wrap">
            {inline(part.trim())}
          </p>
        )
      )}
    </div>
  );
}

function inline(text: string) {
  return text.split(/(`[^`]+`|\*\*[^*]+\*\*)/g).map((t, i) => {
    if (t.startsWith("`") && t.endsWith("`"))
      return (
        <code key={i} className="rounded bg-paper px-1 font-mono text-xs">
          {t.slice(1, -1)}
        </code>
      );
    if (t.startsWith("**") && t.endsWith("**")) return <strong key={i}>{t.slice(2, -2)}</strong>;
    return <Fragment key={i}>{t}</Fragment>;
  });
}
