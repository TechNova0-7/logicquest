
import subprocess
import time
import uuid
import threading


IMAGE_NAME = "logicquest-python-runner:dev"
MAX_CODE_BYTES = 100_000
MAX_OUTPUT_BYTES = 64 * 1024


def execute_code(source_code: str, timeout_seconds: float = 3.0):
    """Execute submitted Python code inside a temporary Docker container."""

    if not isinstance(source_code, str) or not source_code.strip():
        return {
            "status": "error",
            "stdout": "",
            "stderr": "No Python code provided.",
            "execution_time_ms": 0,
            "exit_code": 1,
        }

    if len(source_code.encode("utf-8")) > MAX_CODE_BYTES:
        return {
            "status": "error",
            "stdout": "",
            "stderr": "Code exceeds the 100 KB limit.",
            "execution_time_ms": 0,
            "exit_code": 1,
        }

    if not 0 < timeout_seconds <= 10:
        raise ValueError("Timeout must be between 0 and 10 seconds.")

    container_name = f"logicquest-{uuid.uuid4().hex[:12]}"

    command = [
        "docker", "run",
        "--rm",
        "--name", container_name,
        "-i",
        "--network", "none",
        "--memory", "128m",
        "--cpus", "0.5",
        "--pids-limit", "32",
        "--read-only",
        "--tmpfs", "/tmp:rw,noexec,nosuid,size=16m",
        "--cap-drop", "ALL",
        "--security-opt", "no-new-privileges",
        IMAGE_NAME,
    ]

    start_time = time.perf_counter()
    output = {"stdout": bytearray(), "stderr": bytearray()}
    output_size = 0
    output_lock = threading.Lock()
    output_limit_reached = threading.Event()

    def read_stream(stream, key):
        nonlocal output_size

        try:
            while True:
                chunk = stream.read(4096)
                if not chunk:
                    break

                with output_lock:
                    remaining = MAX_OUTPUT_BYTES - output_size
                    if remaining > 0:
                        saved = chunk[:remaining]
                        output[key].extend(saved)
                        output_size += len(saved)

                    if len(chunk) > remaining:
                        output_limit_reached.set()
        except (OSError, ValueError):
            pass

    def write_input(stream):
        try:
            stream.write(source_code.encode("utf-8"))
            stream.close()
        except (BrokenPipeError, OSError, ValueError):
            pass

    def cleanup_container():
        subprocess.run(
            ["docker", "rm", "-f", container_name],
            capture_output=True,
            timeout=5,
            check=False,
        )

    process = None

    try:
        process = subprocess.Popen(
            command,
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
        )

        readers = [
            threading.Thread(
                target=read_stream,
                args=(process.stdout, "stdout"),
                daemon=True,
            ),
            threading.Thread(
                target=read_stream,
                args=(process.stderr, "stderr"),
                daemon=True,
            ),
        ]

        writer = threading.Thread(
            target=write_input,
            args=(process.stdin,),
            daemon=True,
        )

        for thread in readers:
            thread.start()
        writer.start()

        while process.poll() is None:
            elapsed = time.perf_counter() - start_time

            if output_limit_reached.is_set():
                process.kill()
                cleanup_container()
                status = "output_limit"
                break

            if elapsed >= timeout_seconds:
                process.kill()
                cleanup_container()
                status = "timeout"
                break

            time.sleep(0.01)
        else:
            status = "success" if process.returncode == 0 else "error"

        try:
            process.wait(timeout=2)
        except subprocess.TimeoutExpired:
            process.kill()
            process.wait()

        for thread in readers:
            thread.join(timeout=1)

        writer.join(timeout=1)

        elapsed_ms = round(
            (time.perf_counter() - start_time) * 1000, 2
        )

        stdout = output["stdout"].decode("utf-8", errors="replace")
        stderr = output["stderr"].decode("utf-8", errors="replace")

        if status == "timeout":
            stderr = "Execution exceeded the time limit."
        elif status == "output_limit":
            stderr = "Output exceeded the 64 KB limit."

        return {
            "status": status,
            "stdout": stdout,
            "stderr": stderr,
            "execution_time_ms": elapsed_ms,
            "exit_code": process.returncode if status in ("success", "error") else None,
        }

    except (OSError, subprocess.SubprocessError) as error:
        if process is not None and process.poll() is None:
            process.kill()
            process.wait()

        cleanup_container()

        return {
            "status": "error",
            "stdout": "",
            "stderr": f"Execution service error: {error}",
            "execution_time_ms": round(
                (time.perf_counter() - start_time) * 1000, 2
            ),
            "exit_code": None,
        }


if __name__ == "__main__":
    import json

    test_code = '''
print("Hello from LogicQuest!")
print("Addition:", 10 + 20)
'''

    print(json.dumps(execute_code(test_code), indent=4))
