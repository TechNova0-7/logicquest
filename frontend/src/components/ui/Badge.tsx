import type { HTMLAttributes } from "react";
import { cn } from "@/lib/cn";

type Tone = "sun" | "soft" | "paper" | "danger" | "success";

const toneClasses: Record<Tone, string> = {
  sun: "bg-sun text-ink border-ink",                  // +15 XP, NOW
  soft: "bg-brand-soft text-ink border-ink",          // LOOPS
  paper: "bg-paper text-ink border-ink",
  danger: "bg-danger/15 text-danger border-danger",   // NOT YET
  success: "bg-success/15 text-success border-success", // PASSED
};

interface BadgeProps extends HTMLAttributes<HTMLSpanElement> {
  tone?: Tone;
}

export function Badge({ tone = "paper", className, ...props }: BadgeProps) {
  return (
    <span
      className={cn(
        "inline-flex items-center rounded-full border-2 px-2.5 py-0.5 text-xs font-bold uppercase tracking-wide",
        toneClasses[tone],
        className
      )}
      {...props}
    />
  );
}