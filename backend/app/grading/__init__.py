"""
Grade a submission against the challenge's test cases, using the Docker sandbox.

    from app.grading import grade
    result = grade(challenge_id, code)          # -> GradeResult
    result.passed, result.status, result.cases

Test cases come from database/logicquest_backup.sql (table test_cases) until the
backend talks to PostgreSQL/Supabase. Swap TestCaseSource for a DB version then.
"""

from .grader import GradeResult, grade, set_executor
from .test_cases import get_test_cases, set_test_case_source

__all__ = ["grade", "GradeResult", "set_executor", "get_test_cases", "set_test_case_source"]
