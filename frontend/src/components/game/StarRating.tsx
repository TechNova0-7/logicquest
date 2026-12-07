import { cn } from "@/lib/cn";

// 0-3 stars for a question (3 = no failed submits)
interface StarRatingProps {
  stars: number;
  size?: "sm" | "lg";
  className?: string;
}

export function StarRating({ stars, size = "sm", className }: StarRatingProps) {
  return (
    <span
      className={cn("inline-flex gap-0.5", size === "lg" ? "text-4xl" : "text-sm", className)}
      aria-label={`${stars} of 3 stars`}
    >
      {[1, 2, 3].map((n) => (
        <span key={n} className={n <= stars ? "text-[#f59e0b]" : "text-ink/20"}>
          ★
        </span>
      ))}
    </span>
  );
}
