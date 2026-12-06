export default function Home() {
  return (
    <main className="mx-auto max-w-3xl space-y-6 p-8">
      <div className="rounded-card border-2 border-ink bg-paper p-6 shadow-hard">
        <p className="text-xs font-bold uppercase tracking-wide">
          World 2 · Loops
        </p>
        <h1 className="mt-1 text-4xl font-bold">PALINDROME NUMBER</h1>
        <p className="mt-2">Theme test: fonts, colours, borders, shadows.</p>
      </div>

      <div className="flex gap-4">
        <button className="rounded-xl border-2 border-ink bg-brand px-5 py-3 font-bold text-paper shadow-hard transition active:translate-x-1 active:translate-y-1 active:shadow-none">
          Next step →
        </button>
        <button className="rounded-xl border-2 border-ink bg-paper px-5 py-3 font-bold shadow-hard">
          ← Back
        </button>
      </div>

      <pre className="rounded-card bg-editor p-4 font-mono text-sm text-paper">
        n = int(input())
      </pre>
            {/* Pink Submit button */}
      <button className="rounded-xl border-2 border-ink bg-hot px-5 py-3 font-bold text-ink shadow-hard transition active:translate-x-1 active:translate-y-1 active:shadow-none">
        Submit
      </button>

      {/* Progress bar: 2 of 10 done */}
      <div className="h-4 w-full overflow-hidden rounded-full border-2 border-ink bg-cream">
        <div className="h-full bg-brand" style={{ width: "20%" }} />
      </div>
    </main>
  );
}