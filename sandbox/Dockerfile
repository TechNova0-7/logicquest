FROM python:3.12-slim

WORKDIR /app

# Copy dependencies first
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY executor.py .

# Start the application
CMD ["python", "executor.py"]