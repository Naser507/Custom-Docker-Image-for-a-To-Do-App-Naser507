# Base image
FROM python:3.9-slim

# Working directory inside container
WORKDIR /app

# Copy dependencies first (for better caching)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy app code
COPY . .

# Create a mountable data directory
VOLUME ["/data"]

# Expose port
EXPOSE 5000

# Run the app
CMD ["python", "app.py"]
