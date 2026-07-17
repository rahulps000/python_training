# Base Image
FROM python:3.8-slim

# Set wrking directory inside container
WORKDIR /python-inventory-api

# Copy dependency file
COPY requirements.txt .

# Install python deps
RUN pip install --upgrade pip && pip install -r requirements.txt

# Copy application code
COPY . .

# Expose application port
EXPOSE 8000

# Start application
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
