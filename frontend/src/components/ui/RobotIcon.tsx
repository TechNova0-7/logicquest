interface RobotIconProps {
  className?: string;
}

export function RobotIcon({ className }: RobotIconProps) {
  return (
    <svg
      viewBox="0 0 24 24"
      className={className}
      fill="none"
      stroke="currentColor"
      strokeWidth="2"
      strokeLinecap="round"
      aria-hidden="true"
    >
      <line x1="12" y1="2" x2="12" y2="5" />
      <rect x="4" y="5" width="16" height="14" rx="4" />
      <circle cx="9" cy="11" r="1" fill="currentColor" />
      <circle cx="15" cy="11" r="1" fill="currentColor" />
      <path d="M9 15c1.5 1.2 4.5 1.2 6 0" />
    </svg>
  );
}