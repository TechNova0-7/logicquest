
import pytest

from sandbox.runner import execute_code


def test_successful_execution():
    result = execute_code('print("Hello LogicQuest!")')

    assert result["status"] == "success"
    assert result["stdout"].strip() == "Hello LogicQuest!"
    assert result["stderr"] == ""
    assert result["exit_code"] == 0


def test_runtime_error():
    result = execute_code("print(10 / 0)")

    assert result["status"] == "error"
    assert "ZeroDivisionError" in result["stderr"]
    assert result["exit_code"] == 1


def test_syntax_error():
    result = execute_code('print("Hello"')

    assert result["status"] == "error"
    assert "SyntaxError" in result["stderr"]
    assert result["exit_code"] == 1


def test_timeout():
    result = execute_code(
        "while True:\n    pass",
        timeout_seconds=2
    )

    assert result["status"] == "timeout"
    assert "time limit" in result["stderr"].lower()
    assert result["exit_code"] is None


def test_empty_code():
    result = execute_code("")

    assert result["status"] == "error"
    assert "No Python code provided" in result["stderr"]
    assert result["exit_code"] == 1


def test_output_limit():
    result = execute_code(
        "while True:\n    print('LogicQuest output test')",
        timeout_seconds=5
    )

    assert result["status"] == "output_limit"
    assert "64 KB limit" in result["stderr"]
    assert result["exit_code"] is None


def test_code_size_limit():
    result = execute_code("a" * 100_001)

    assert result["status"] == "error"
    assert "100 KB limit" in result["stderr"]


def test_invalid_timeout():
    with pytest.raises(ValueError):
        execute_code("print('Hello')", timeout_seconds=11)
