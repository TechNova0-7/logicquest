import type { ButtonHTMLAttributes } from "react";
import { cn } from "@/lib/cn";

type Variant = "primary" | "pink" | "white";

const variantClasses: Record<Variant, string> = {
  primary: "bg-brand text-paper",
  pink: "bg-hot text-ink",
  white: "bg-paper text-ink",
};

// Button styles as a function, so a <Link> can look like a button too
export function buttonClasses(variant: Variant = "primary", className?: string) {
  return cn(
    "inline-flex select-none items-center justify-center gap-2 rounded-xl border-2 border-ink px-5 py-3 font-bold shadow-hard transition",
    "active:translate-x-1 active:translate-y-1 active:shadow-none",
    "disabled:pointer-events-none disabled:opacity-50",
    variantClasses[variant],
    className
  );
}

interface ButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: Variant;
}

export function Button({
  variant = "primary",
  type = "button",
  className,
  ...props
}: ButtonProps) {
  return <button type={type} className={buttonClasses(variant, className)} {...props} />;
}