

\# LogicQuest - Python Execution Engine



\## Overview



The Python execution engine runs submitted Python code inside temporary Docker containers.



It is designed to be integrated with the LogicQuest backend.



\## Project Structure



```text

sandbox/

├── Dockerfile

├── executor.py

├── runner.py

├── requirements.txt

└── README.md

```



\## Prerequisites



\- Python 3.12+

\- Docker Desktop or Docker Engine

\- Docker CLI accessible from PowerShell



\## Build Docker Image



Run this command from the project root:



```powershell

docker build -t logicquest-python-runner:dev .\\sandbox

```



\## Run the Execution Engine



Import the execution function from the project root:



```python

from sandbox.runner import execute\_code



result = execute\_code(

&#x20;   source\_code="print('Hello from LogicQuest!')",

&#x20;   timeout\_seconds=3

)



print(result)

```



\## Function Signature



```python

execute\_code(source\_code: str, timeout\_seconds: float = 3.0)

```



\- `source\_code`: Python program to execute.

\- `timeout\_seconds`: Execution timeout between 0 and 10 seconds.



\## Response Format



```json

{

&#x20;   "status": "success",

&#x20;   "stdout": "Hello from LogicQuest!\\n",

&#x20;   "stderr": "",

&#x20;   "execution\_time\_ms": 450.25,

&#x20;   "exit\_code": 0

}

```



\## Supported Execution Statuses



| Status | Description |

|---|---|

| success | Code executed successfully |

| error | Runtime, syntax, or execution service error |

| timeout | Execution exceeded the time limit |

| output\_limit | Output exceeded the 64 KB limit |



\## Execution Restrictions



The current development configuration includes:



\- Maximum submitted code size: 100 KB

\- Maximum captured output: 64 KB

\- Default execution timeout: 3 seconds

\- Maximum configurable timeout: 10 seconds

\- Container memory limit: 128 MB

\- CPU limit: 0.5 CPU

\- Network access disabled

\- Read-only container filesystem

\- Temporary container cleanup



\*\*Security note:\*\* This is a development prototype, not a production-grade security boundary for arbitrary untrusted code. Stronger isolation and additional hardening are required before public deployment.



\## Backend Integration



The backend can import the function:



```python

from sandbox.runner import execute\_code

```



The backend is responsible for receiving submissions, validating challenges and languages, and returning execution results to the frontend.
