import type { HTMLAttributes } from "react";
import { cn } from "@/lib/cn";

type Tone = "paper" | "brand" | "hot" | "soft";

const toneClasses: Record<Tone, string> = {
  paper: "bg-paper text-ink",      // normal white card
  brand: "bg-brand text-paper",    // blue XP card
  hot: "bg-hot text-ink",          // pink "New badge" card
  soft: "bg-brand-soft text-ink",  // light blue hint panel
};

interface CardProps extends HTMLAttributes<HTMLDivElement> {
  tone?: Tone;
}

export function Card({ tone = "paper", className, ...props }: CardProps) {
  return (
    <div
      className={cn(
        "rounded-card border-2 border-ink p-5 shadow-hard",
        toneClasses[tone],
        className
      )}
      {...props}
    />
  );
}