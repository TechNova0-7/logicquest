// One moment in the program's run
export interface TraceStep {
  line: number;                       // which line just ran (1-based)
  message: string;                    // Py's explanation of this step
  variables: Record<string, string>;  // every variable's value right now
  changed?: string;                   // the variable that changed in this step
  check?: string;                     // a condition being tested, e.g. "121 > 0 → True"
  output: string;                     // everything printed so far
}

export interface ExecutionTrace {
  challengeId: string;
  code: string;
  input: string;
  expectedOutput: string;
  steps: TraceStep[];
}