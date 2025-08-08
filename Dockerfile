# Step 1: Use official Python image
FROM python:3.12-slim

# Step 2: Set work directory
WORKDIR /app

# Step 3: Install system dependencies
# - gcc & musl-dev for compiling Python packages
# - default-libmysqlclient-dev & pkg-config for mysqlclient
RUN apt-get update && apt-get install -y \
    gcc \
    default-libmysqlclient-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Step 4: Copy requirements and install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Step 5: Copy project files
COPY . .

# Step 6: Expose port
EXPOSE 8000

# Step 7: Start Django
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
