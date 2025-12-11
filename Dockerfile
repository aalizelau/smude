# Use Python 3.8 slim image for smaller size
FROM python:3.8-slim

# Set working directory
WORKDIR /app

# Install system dependencies required for OpenCV, scipy, and other packages
RUN apt-get update && apt-get install -y \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libgomp1 \
    libgfortran5 \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first for better caching
COPY requirements.txt .

# Install Python dependencies
# Use --no-cache-dir to reduce image size
RUN pip install --no-cache-dir -r requirements.txt

# Copy the smude package
COPY smude/ /app/smude/
COPY setup.py /app/

# Install the package
RUN pip install --no-cache-dir -e .

# Create directories for input/output
RUN mkdir -p /app/input /app/output

# Set environment variables
ENV PYTHONUNBUFFERED=1
ENV LC_ALL=C.UTF-8
ENV LANG=C.UTF-8

# Expose port for future FastAPI integration
EXPOSE 8001

# Default command runs the CLI help
# This can be overridden in docker-compose or docker run
CMD ["smude", "-h"]
