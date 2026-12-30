# 1. Base image
FROM python:3.13-slim

# 2. Working directory
WORKDIR /app

# 3. Python environment configuration
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# 4. Copy requirements
COPY requirements.txt .

# 5. Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 6. Copy project files
COPY . .

# 7. Application port
EXPOSE 8000

# 8. Start Django application
CMD ["gunicorn", "bizmind.wsgi:application", "--bind", "0.0.0.0:8000"]