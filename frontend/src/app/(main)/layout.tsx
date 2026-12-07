import { TopBar } from "@/components/layout/TopBar";
import { BottomNav } from "@/components/layout/BottomNav";
import { mockUser } from "@/data/mock-game";

export default function MainLayout({
  children,
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <>
      <TopBar user={mockUser} />
      <div className="pb-24 md:pb-0 md:pl-56">{children}</div>
      <BottomNav />
    </>
  );
}