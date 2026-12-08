"""
Runs the student's code once per test case inside ONE sandbox container
(Docker start-up is the slow part, so all cases share it), then compares output.

How input is fed: the sandbox already uses stdin to receive the code, so the
wrapper swaps sys.stdin for each case's input_data and silences input() prompts
(so input("Enter a number: ") doesn't break the expected output).
"""

import json
import secrets
from dataclasses import asdict, dataclass, field

from .test_cases import get_test_cases

TIMEOUT_SECONDS = 8.0       # whole run, all cases together (sandbox max is 10)
CASE_TIMEOUT_SECONDS = 2    # per case, inside the container

_executor = None


def set_executor(fn) -> None:
    """fn(code, timeout_seconds) -> sandbox result dict. None = the real Docker sandbox."""
    global _executor
    _executor = fn


def _execute(code: str, timeout_seconds: float) -> dict:
    if _executor is not None:
        return _executor(code, timeout_seconds=timeout_seconds)
    from sandbox.runner import execute_code
    return execute_code(code, timeout_seconds=timeout_seconds)


@dataclass
class GradeResult:
    passed: bool
    status: str                  # passed | failed | error | timeout | output_limit | no_test_cases
    message: str
    cases_total: int = 0
    cases_passed: int = 0
    cases: list[dict] = field(default_factory=list)
    execution_result: dict = field(default_factory=dict)

    @property
    def sandbox_status(self) -> str:
        """success / error / timeout / output_limit, as the gamification hook expects."""
        if self.status in ("timeout", "output_limit"):
            return self.status
        if any(c.get("error") == "Time limit exceeded" for c in self.cases):
            return "timeout"
        return self.execution_result.get("status", "success")

    def to_dict(self) -> dict:
        return asdict(self)


def normalize(text: str) -> str:
    """Ignore Windows line endings, trailing spaces and blank lines at the end."""
    lines = [line.rstrip() for line in text.replace("\r\n", "\n").split("\n")]
    while lines and not lines[-1]:
        lines.pop()
    while lines and not lines[0]:
        lines.pop(0)
    return "\n".join(lines)


_WRAPPER = r'''
import builtins, contextlib, io, json, signal, sys
_CODE = {code!r}
_INPUTS = {inputs!r}
_MARK = {mark!r}
_real_stdout = sys.stdout
_results = []
def _no_prompt_input(prompt=""):
    line = sys.stdin.readline()
    if not line:
        raise EOFError("EOF when reading a line (the program asked for more input than the test gives)")
    return line.rstrip("\n")
class _CaseTimeout(BaseException):
    pass
def _on_alarm(signum, frame):
    raise _CaseTimeout()
_HAS_ALARM = hasattr(signal, "SIGALRM")   # Linux container: yes; Windows (local tests): no
if _HAS_ALARM:
    signal.signal(signal.SIGALRM, _on_alarm)
try:
    _compiled = compile(_CODE, "<user_code>", "exec")
except SyntaxError as e:
    _compiled = None
    _syntax = f"SyntaxError: {{e.msg}} (line {{e.lineno}})"
for _inp in _INPUTS:
    _out = io.StringIO()
    _err = ""
    sys.stdin = io.StringIO(_inp if _inp.endswith("\n") or not _inp else _inp + "\n")
    builtins.input = _no_prompt_input
    if _compiled is None:
        _err = _syntax
    else:
        if _HAS_ALARM:
            signal.alarm({case_timeout})
        try:
            with contextlib.redirect_stdout(_out):
                exec(_compiled, {{"__name__": "__main__"}})
        except _CaseTimeout:
            _err = "Time limit exceeded"
        except SystemExit:
            pass
        except Exception as e:
            _err = f"{{type(e).__name__}}: {{e}}"
        finally:
            if _HAS_ALARM:
                signal.alarm(0)
    _results.append({{"stdout": _out.getvalue()[:20000], "error": _err}})
_real_stdout.write("\n" + _MARK + json.dumps(_results) + "\n")
'''


def _build_program(code: str, inputs: list[str], mark: str) -> str:
    return _WRAPPER.format(code=code, inputs=inputs, mark=mark, case_timeout=CASE_TIMEOUT_SECONDS)


def grade(challenge_id: int, code: str) -> GradeResult:
    cases = get_test_cases(challenge_id)

    if not cases:
        # No test cases for this challenge yet: best we can do is "it ran without crashing".
        run = _execute(code, TIMEOUT_SECONDS)
        ok = run["status"] == "success"
        return GradeResult(
            passed=ok,
            status="no_test_cases" if ok else run["status"],
            message=("No test cases for this challenge yet, so it passes if it runs without errors."
                     if ok else "Your code did not run successfully."),
            execution_result=run,
        )

    mark = f"@@LQ_RESULTS_{secrets.token_hex(8)}@@"
    run = _execute(_build_program(code, [c["input"] for c in cases], mark), TIMEOUT_SECONDS)

    raw = run.get("stdout", "")
    if run["status"] != "success" or mark not in raw:
        status = run["status"] if run["status"] in ("timeout", "output_limit") else "error"
        messages = {"timeout": "Your code took too long (is there an endless loop?).",
                    "output_limit": "Your code printed too much output."}
        return GradeResult(False, status, messages.get(status, "Your code could not be run."),
                           cases_total=len(cases), execution_result=run)

    outputs = json.loads(raw.rsplit(mark, 1)[1].strip())
    results = []
    for case, out in zip(cases, outputs):
        ok = not out["error"] and normalize(out["stdout"]) == normalize(case["expected"])
        item = {"number": case["number"], "passed": ok, "hidden": case["hidden"]}
        if not case["hidden"]:
            item.update(input=case["input"], expected=case["expected"],
                        actual=out["stdout"], error=out["error"])
        elif out["error"]:
            item["error"] = out["error"]
        results.append(item)

    passed_count = sum(r["passed"] for r in results)
    all_ok = passed_count == len(cases)
    any_error = any(r.get("error") for r in results)
    run_public = {**run, "stdout": raw.rsplit(mark, 1)[0].rstrip("\n")}
    return GradeResult(
        passed=all_ok,
        status="passed" if all_ok else ("error" if any_error else "failed"),
        message=(f"All {len(cases)} test cases passed!" if all_ok
                 else f"{passed_count} of {len(cases)} test cases passed."),
        cases_total=len(cases),
        cases_passed=passed_count,
        cases=results,
        execution_result=run_public,
    )
