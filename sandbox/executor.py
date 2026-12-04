import sys


def main():
    # Read submitted Python code from standard input
    source_code = sys.stdin.read()

    if not source_code.strip():
        print("Error: No Python code was provided.", file=sys.stderr)
        sys.exit(1)

    try:
        # Compile and execute the submitted code
        compiled_code = compile(
            source_code,
            "<user_code>",
            "exec"
        )

        exec(compiled_code, {"__name__": "__main__"})

    except Exception as error:
        print(f"{type(error).__name__}: {error}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()