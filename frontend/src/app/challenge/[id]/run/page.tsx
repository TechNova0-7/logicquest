import Link from "next/link";
import { notFound } from "next/navigation";
import { Badge } from "@/components/ui/Badge";
import { buttonClasses } from "@/components/ui/Button";
import { Visualizer } from "@/components/visualizer/Visualizer";
import { getMockTrace } from "@/data/mock-trace";

interface RunPageProps {
  params: Promise<{ id: string }>;
}

export default async function RunPage({ params }: RunPageProps) {
  const { id } = await params;
  const trace = getMockTrace(id);

  if (!trace) notFound();

  return (
    <>
      <header className="sticky top-0 z-20 h-16 border-b-2 border-ink bg-paper">
        <div className="flex h-full items-center justify-between gap-2 px-3 md:px-8">
          <div className="flex items-center gap-3">
            <Link href={`/challenge/${id}`} className={buttonClasses("white", "px-3 py-1.5 text-sm")}>
              ← Back to code
            </Link>
            <h1 className="hidden font-bold uppercase sm:block">See my code run</h1>
          </div>
          <Badge tone="sun" className="md:text-sm">
            Input: {trace.input}
          </Badge>
        </div>
      </header>

      <main className="mx-auto max-w-6xl p-4 md:p-6">
        <Visualizer trace={trace} />
      </main>
    </>
  );
}