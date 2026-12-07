import type { ExecutionTrace } from "@/types/trace";

const code = `n = int(input())
rev = 0
while n > 0:
    digit = n % 10
    rev = rev * 10 + digit
    n = n // 10

if rev == n:
    print("Palindrome")
else:
    print("Not Palindrome")
`;

export const mockTrace: ExecutionTrace = {
  challengeId: "palindrome",
  code,
  input: "121",
  expectedOutput: "Palindrome",
  steps: [
    { line: 1, message: "n reads the input: 121.", variables: { n: "121" }, changed: "n", output: "" },
    { line: 2, message: "rev starts at 0. It will hold the reversed number.", variables: { n: "121", rev: "0" }, changed: "rev", output: "" },
    { line: 3, message: "Is n bigger than 0? Yes, so the loop runs.", variables: { n: "121", rev: "0" }, check: "121 > 0 → True", output: "" },
    { line: 4, message: "n % 10 takes the last digit: 1.", variables: { n: "121", rev: "0", digit: "1" }, changed: "digit", output: "" },
    { line: 5, message: "Add the digit to the end of rev.", variables: { n: "121", rev: "1", digit: "1" }, changed: "rev", output: "" },
    { line: 6, message: "n // 10 drops the last digit.", variables: { n: "12", rev: "1", digit: "1" }, changed: "n", output: "" },
    { line: 3, message: "Is n bigger than 0? Yes, loop again.", variables: { n: "12", rev: "1", digit: "1" }, check: "12 > 0 → True", output: "" },
    { line: 4, message: "Last digit of 12 is 2.", variables: { n: "12", rev: "1", digit: "2" }, changed: "digit", output: "" },
    { line: 5, message: "rev becomes 1 × 10 + 2 = 12.", variables: { n: "12", rev: "12", digit: "2" }, changed: "rev", output: "" },
    { line: 6, message: "n becomes 1.", variables: { n: "1", rev: "12", digit: "2" }, changed: "n", output: "" },
    { line: 3, message: "Is n bigger than 0? Yes, one more time.", variables: { n: "1", rev: "12", digit: "2" }, check: "1 > 0 → True", output: "" },
    { line: 4, message: "Last digit of 1 is 1.", variables: { n: "1", rev: "12", digit: "1" }, changed: "digit", output: "" },
    { line: 5, message: "rev becomes 12 × 10 + 1 = 121.", variables: { n: "1", rev: "121", digit: "1" }, changed: "rev", output: "" },
    { line: 6, message: "n becomes 0. Watch out: the original number is gone.", variables: { n: "0", rev: "121", digit: "1" }, changed: "n", output: "" },
    { line: 3, message: "Is n bigger than 0? No, so the loop ends.", variables: { n: "0", rev: "121", digit: "1" }, check: "0 > 0 → False", output: "" },
    { line: 8, message: "Compare rev with n. But n is 0 now, not 121!", variables: { n: "0", rev: "121", digit: "1" }, check: "121 == 0 → False", output: "" },
    { line: 11, message: "The check failed, so the else branch prints.", variables: { n: "0", rev: "121", digit: "1" }, output: "Not Palindrome" },
  ],
};

export function getMockTrace(challengeId: string): ExecutionTrace | undefined {
  return mockTrace.challengeId === challengeId ? mockTrace : undefined;
}