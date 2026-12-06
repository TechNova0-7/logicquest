import { Button } from "@/components/ui/Button";
import { Card } from "@/components/ui/Card";
import { Badge } from "@/components/ui/Badge";
import { ProgressBar } from "@/components/ui/ProgressBar";

export default function Home() {
  return (
    <main className="mx-auto max-w-3xl space-y-6 p-8">
      {/* World progress, like the top of your map screen */}
      <Card>
        <div className="flex items-center justify-between">
          <h2 className="text-xl font-bold">WORLD 2 · LOOPS</h2>
          <span className="text-sm font-bold">Level 2</span>
        </div>
        <ProgressBar value={2} max={10} className="mt-3" />
        <p className="mt-2 text-sm">2 of 10 done · solve 7 to open Level 3</p>
      </Card>

      <Card>
        <div className="flex gap-2">
          <Badge tone="sun">+15 XP</Badge>
          <Badge tone="soft">Loops</Badge>
        </div>
        <h1 className="mt-3 text-4xl font-bold">PALINDROME NUMBER</h1>
      </Card>

      <div className="flex flex-wrap gap-4">
        <Button>Next step →</Button>
        <Button variant="white">← Back</Button>
        <Button variant="pink">Submit</Button>
      </div>

      {/* XP card, like your Solved screen */}
      <div className="grid grid-cols-2 gap-4">
        <Card tone="brand">
          <div className="flex items-baseline justify-between">
            <p className="text-3xl font-bold">+13 XP</p>
            <p className="text-sm">15 − 2 for the hint</p>
          </div>
          <ProgressBar value={1253} max={2000} tone="sun" className="mt-3" />
          <p className="mt-2 text-sm font-bold">Level 7 · 1,253 XP</p>
        </Card>

        <Card tone="hot">
          <Badge>New badge</Badge>
          <p className="mt-2 text-xl font-bold">Bug Hunter</p>
        </Card>
      </div>
    </main>
  );
}