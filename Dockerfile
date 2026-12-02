# Use the official Python runtime as a parent image
FROM python:3.12-slim

# Prevent python from writing .pyc files and enable stdout buffering
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PIP_NO_CACHE_DIR=1
ENV PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /app

# Copy only requirements for better caching
COPY requirements.txt .

# Install pip dependencies
RUN pip install --no-cache-dir -r requirements.txt

# copy app source
COPY ./src/ .

# Expose the port uvicorn listen on
EXPOSE 8000

# Run the app with uvicorn
CMD ["uvicorn","main:app","--host","0.0.0.0","--port","8000"]