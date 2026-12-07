import { TopBar } from "@/components/layout/TopBar";
import { BottomNav } from "@/components/layout/BottomNav";
import { mockUser } from "@/data/mock-game";

export default function MainLayout({
  children,
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <>
      <TopBar user={mockUser} />
      <div className="mx-auto max-w-5xl pb-24">{children}</div>
      <BottomNav />
    </>
  );
}