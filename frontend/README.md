# LogicQuest — Frontend

The web app for **LogicQuest**, a gamified platform for learning Python and logical thinking through coding challenges, step-by-step code visualization and rewards.

> **Status: in development — running on mock data.**
> All screens, navigation and interactions work, but the data (user, map, challenges, test results, code traces) comes from local mock files in `src/data/`. Connecting to the real backend is the next major task — see [Backend integration plan](#backend-integration-plan).

---

## Tech stack

| Tool | Version | Why |
|---|---|---|
| [Next.js](https://nextjs.org/) (App Router) | 16.x | React framework: file-based routing, layouts, Server Components |
| [React](https://react.dev/) | 19.x | UI library (Next.js is built on React) |
| [TypeScript](https://www.typescriptlang.org/) | 5.x | Types catch mistakes while typing and document the data shapes |
| [Tailwind CSS](https://tailwindcss.com/) | 4.x | Utility classes; design tokens live in `globals.css` |
| [@monaco-editor/react](https://github.com/suren-atoyan/monaco-react) | latest | The VS Code editor, used for writing Python |
| [lucide-react](https://lucide.dev/) | latest | Icons |
| [clsx](https://github.com/lukeed/clsx) + [tailwind-merge](https://github.com/dcastil/tailwind-merge) | latest | Combine class names and resolve Tailwind conflicts (`cn()` helper) |

All tools are free and open source.

> **Note on the stack:** the project spec says *React + TypeScript*. This app uses **Next.js**, which is built on React, so it meets that requirement and adds routing and project structure on top.

---

## Getting started

### Requirements
- **Node.js 20 or newer** (LTS recommended) — check with `node -v`
- **Git**

### Run it locally (Windows PowerShell)

```powershell
git clone https://github.com/TechNova0-7/logicquest.git
cd logicquest
git checkout feature/frontend
cd frontend
npm install
npm run dev
```

Open **http://localhost:3000**.

### Scripts

| Command | What it does |
|---|---|
| `npm run dev` | Start the development server with hot reload |
| `npm run build` | Build the production version |
| `npm run start` | Run the production build |
| `npm run lint` | Check code with ESLint |

---

## Pages

| URL | Page | File |
|---|---|---|
| `/` | Dashboard *(currently a temporary test page)* | `src/app/(main)/page.tsx` |
| `/map` | World map — winding path of questions | `src/app/(main)/map/page.tsx` |
| `/practice` | Practice *(placeholder)* | `src/app/(main)/practice/page.tsx` |
| `/badges` | Badges *(placeholder)* | `src/app/(main)/badges/page.tsx` |
| `/me` | Profile *(placeholder)* | `src/app/(main)/me/page.tsx` |
| `/challenge/[id]` | Challenge page — problem, editor, tests, hints | `src/app/challenge/[id]/page.tsx` |
| `/challenge/[id]/run` | "See my code run" — step-by-step visualizer | `src/app/challenge/[id]/run/page.tsx` |

Try it: **http://localhost:3000/challenge/palindrome** (the only challenge in the mock data).

**Routing notes**
- A folder with a `page.tsx` becomes a URL.
- `(main)` in brackets is a **route group**: it shares a layout (TopBar + navigation) but does **not** appear in the URL.
- `[id]` in square brackets is a **dynamic route**: one page handles every challenge (`/challenge/palindrome`, `/challenge/fizzbuzz`, …).
- Challenge pages live outside `(main)`, so they use their own header instead of the shared navigation.

---

## Folder structure

```
frontend/
├── src/
│   ├── app/                     Pages and layouts (each folder = a URL)
│   │   ├── layout.tsx           Root layout: fonts, yellow background (all pages)
│   │   ├── globals.css          Tailwind + design tokens (colours, shadows, radius)
│   │   ├── (main)/              Pages with TopBar + navigation
│   │   │   ├── layout.tsx
│   │   │   ├── page.tsx         /
│   │   │   ├── map/  practice/  badges/  me/
│   │   └── challenge/[id]/
│   │       ├── page.tsx         /challenge/[id]
│   │       └── run/page.tsx     /challenge/[id]/run
│   │
│   ├── components/
│   │   ├── ui/                  Small reusable building blocks
│   │   ├── layout/              App shell (TopBar, navigation)
│   │   ├── map/                 World map pieces
│   │   ├── challenge/           Challenge page pieces
│   │   └── visualizer/          "See my code run" pieces
│   │
│   ├── data/                    MOCK DATA — replaced by API calls later
│   ├── lib/                     Helper functions (no UI)
│   └── types/                   TypeScript types = the data contract with the backend
│
└── package.json
```

---

## Components

### `components/ui` — building blocks
| Component | Purpose |
|---|---|
| `Button` | Chunky button with variants `primary` (blue), `pink`, `white`. Also exports `buttonClasses()` so a `<Link>` can look like a button. |
| `Card` | White or coloured box with border and hard shadow. Tones: `paper`, `brand`, `hot`, `soft`. |
| `Badge` | Small pill label (`+15 XP`, `LOOPS`, `NOT YET`). Tones: `sun`, `soft`, `paper`, `danger`, `success`. |
| `ProgressBar` | Takes `value` and `max`, calculates the percentage (clamped 0–100%). |
| `RobotIcon` | The LogicQuest robot ("Py"), used in the logo, hints and visualizer. |

### `components/layout` — app shell
| Component | Purpose |
|---|---|
| `TopBar` | Logo, XP and streak. Sticky at the top. |
| `BottomNav` | Map / Practice / Badges / Me. **Bottom bar on phones, left sidebar on desktop.** Highlights the current page. |

### `components/map` — world map
| Component | Purpose |
|---|---|
| `WorldHeader` | "World 2 · Loops", level, progress bar |
| `LevelPath` | Places the question circles along a sine-wave path and draws the connecting lines (SVG) |
| `PathNode` | One circle: done (blue ✓ + stars), current (big pink ▶), locked (cream 🔒) |
| `NodeLabel` | Label beside the current circle; picks the side with more space |
| `CurrentQuestionCard` | "Up next" card with Start button (desktop only) |

### `components/challenge` — challenge page
| Component | Purpose |
|---|---|
| `ChallengeHeader` | ← Map, breadcrumb (World · Level · Question), XP, streak |
| `ProblemPanel` | Title, description, examples table, rules |
| `ChallengeWorkspace` | **Holds the page's state** (results, submitting, hints used) and connects the panels below |
| `EditorPanel` | Run / Submit buttons, Monaco editor, input box |
| `CodeEditor` | Monaco editor wrapper (Python, custom dark theme) |
| `TestResultsPanel` | "2 / 5 PASSED", ✓/✗ boxes, details of the first visible failure |
| `HintPanel` | Py's hints, revealed one at a time; each costs XP |

### `components/visualizer` — "See my code run"
| Component | Purpose |
|---|---|
| `Visualizer` | **Holds the current step** and connects the panels below |
| `CodePanel` | Read-only code with the current line highlighted (NOW) |
| `StepExplanation` | Py's explanation of the current step |
| `VariablesPanel` | Variables as digit boxes; marks the one that CHANGED and shows its previous value |
| `CheckAndOutput` | The condition being tested (True/False) and the program output vs expected |
| `StepControls` | Back / Next / segmented progress bar (click to jump) / Restart |

### `lib` — helpers
| File | Purpose |
|---|---|
| `cn.ts` | Combine Tailwind classes safely |
| `path.ts` | Map path maths: `x = centre + sin(index × waveSpeed) × amplitude` |
| `rewards.ts` | XP and stars rule: each hint costs a % of XP; stars = 3 − hints (min 1) |

---

## Design system

Design tokens are defined once in `src/app/globals.css` (`@theme`) and become Tailwind classes automatically.

| Token | Class examples | Used for |
|---|---|---|
| `--color-ink` `#111111` | `text-ink`, `border-ink` | Text, borders, shadows |
| `--color-paper` `#ffffff` | `bg-paper` | Cards |
| `--color-sun` `#ffd84d` | `bg-sun` | Background, highlights |
| `--color-brand` `#3d5afe` | `bg-brand` | Blue buttons, XP card |
| `--color-hot` `#ff6b9a` | `bg-hot` | Submit, current level |
| `--color-cream`, `--color-brand-soft`, `--color-success`, `--color-danger`, `--color-editor` | | Tracks, hint panel, pass/fail, editor |
| `--shadow-hard` / `--shadow-hard-sm` | `shadow-hard` | Hard offset shadows |
| `--radius-card` | `rounded-card` | Card corners |
| `bg-dots` (custom utility) | `bg-dots` | Yellow dotted page background |

**Fonts:** Space Grotesk (UI) and JetBrains Mono (code), loaded with `next/font`. The Monaco editor uses Consolas/monospace for accurate cursor positioning.

**Responsive:** mobile-first. Unprefixed classes = phones; `sm:` 640px+, `md:` 768px+ (sidebar navigation appears), `lg:` 1024px+ (two-column layouts). Tested at 360px and 375px widths.

---

## Data and types (the backend contract)

The files in `src/types/` describe **exactly what data the screens need**. The backend should return JSON in these shapes.

| File | Types | Used by |
|---|---|---|
| `types/game.ts` | `User`, `World`, `Level`, `MapNode`, `NodeStatus`, `Stars` | TopBar, map |
| `types/challenge.ts` | `Challenge`, `Example`, `Hint`, `TestResult`, `SubmissionResult` | Challenge page |
| `types/trace.ts` | `ExecutionTrace`, `TraceStep` | Visualizer |

**Design decisions worth knowing**
- **Hidden tests stay on the server.** `Challenge` has no test cases. The frontend only receives results, and hidden tests return only `passed` (no input or expected output), so students can't read answers in DevTools.
- **Derived values are calculated, not stored** — e.g. "2 of 10 done", "2 / 5 passed" and a variable's previous value are computed from the data.
- **Naming:** the frontend uses `camelCase` (`streakDays`). If the API uses `snake_case` (`streak_days`), we'll convert in one place in the API layer.

### Mock data (`src/data/`)
| File | Contains | Replace with |
|---|---|---|
| `mock-game.ts` | `mockUser`, `mockWorlds`, `findMapNode()` | User + map API |
| `mock-challenges.ts` | `mockChallenges`, `getMockChallenge()`, `mockSubmissionResult` | Challenge + submission API |
| `mock-trace.ts` | `mockTrace`, `getMockTrace()` | Code Visualizer API |

---

## Backend integration plan

| Team module | What the frontend needs | Where it plugs in today |
|---|---|---|
| **Backend (FastAPI)** | API endpoints for everything below | New `src/lib/api.ts` replaces `src/data/` |
| **Database (Supabase)** | Users, worlds, levels, challenges, progress | `mockUser`, `mockWorlds`, `getMockChallenge()` |
| **Python Execution Engine** | Run code → pass/fail per test, printed output | `handleSubmit` in `ChallengeWorkspace.tsx` (currently a fake 0.8s delay); Run button in `EditorPanel.tsx` (currently logs to console) |
| **Code Visualizer** | Execution trace in the `ExecutionTrace` shape | `getMockTrace()` |
| **Gamification Service** | XP, stars, streaks, badges (calculated server-side) | `calculateReward()` in `src/lib/rewards.ts` |
| **AI Tutor** *(future)* | Hints and explanations | Disabled **Teach me** button in `HintPanel.tsx` |

**Still to build for integration:** API client, loading and error states, login/authentication, saving progress.

---

## Progress

**Done**
- [x] Project setup (Next.js, TypeScript, Tailwind)
- [x] Design tokens, fonts, reusable UI components
- [x] Types and mock data
- [x] Responsive app shell (TopBar, bottom nav / sidebar)
- [x] World map with winding path, connecting lines and current-question label
- [x] Challenge page: problem panel, Monaco editor, Run/Submit, test results, hints
- [x] Step-by-step code visualizer

**To do**
- [ ] "Solved!" reward screen
- [ ] Dashboard page (currently a test page)
- [ ] Practice, Badges and Me pages
- [ ] Run button output panel
- [ ] Connect to backend APIs

---

## Notes and known issues

- **Monaco loads from a CDN.** `@monaco-editor/react` downloads the editor from jsDelivr when the page opens, so the editor needs an internet connection. It can be bundled locally later if needed.
- **`ERR Canceled` in the console** comes from Monaco cancelling background tasks. It's harmless. Hide it in DevTools by filtering with `-Canceled`.
- **`overrides` in `package.json`:** forces a patched `dompurify` version (a dependency of Monaco) to fix a security advisory. Remove it once Monaco updates its own dependency.
- **`suppressHydrationWarning` on `<body>`:** browser extensions like Grammarly add attributes to `<body>` and trigger a React warning. This only affects that one element's attributes.
- **OneDrive:** if the project lives in a OneDrive folder, hot reload can miss changes. Fix with a hard refresh (`Ctrl + Shift + R`), or delete the `.next` folder and restart. Working outside OneDrive avoids this.
- **Phone testing in Chrome DevTools:** if the bars start moving when scrolling, the page is zoomed — press `Ctrl + Shift + R`.

---

## Git workflow

- Work happens on the **`feature/frontend`** branch.
- Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/): `feat(frontend): ...` for features, `fix(frontend): ...` for bug fixes, `chore(frontend): ...` for setup and maintenance.
