import { notFound } from "next/navigation";
import { ChallengeHeader } from "@/components/challenge/ChallengeHeader";
import { ProblemPanel } from "@/components/challenge/ProblemPanel";
import { ChallengeWorkspace } from "@/components/challenge/ChallengeWorkspace";
import { getMockChallenge } from "@/data/mock-challenges";
import { findMapNode, mockUser } from "@/data/mock-game";

interface ChallengePageProps {
  params: Promise<{ id: string }>;
}

export default async function ChallengePage({ params }: ChallengePageProps) {
  const { id } = await params;
  const challenge = getMockChallenge(id);

  if (!challenge) notFound();

  const location = findMapNode(id);
  const breadcrumb = location
    ? `World ${location.world.number} · Level ${location.level.number} · Question ${location.node.order}`
    : "";

  return (
    <>
      <ChallengeHeader breadcrumb={breadcrumb} user={mockUser} />

      <main className="mx-auto grid max-w-7xl gap-6 p-4 md:p-6 lg:grid-cols-[340px_1fr] lg:items-start">
        <ProblemPanel challenge={challenge} />

        {/* Right side: editor, results and hint go here next */}
        <ChallengeWorkspace challenge={challenge} />
      </main>
    </>
  );
}