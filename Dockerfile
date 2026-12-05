# syntax=docker/dockerfile:1
FROM node:18-alpine AS base

# Install system dependencies: Python, pip, FFmpeg
RUN apk add --no-cache python3 py3-pip ffmpeg curl

# Install yt-dlp via pip
RUN pip3 install --no-cache-dir --upgrade yt-dlp

WORKDIR /app

# Copy dependency files first for better layer caching
COPY package*.json ./
RUN npm install --production

# Copy application source
COPY . .

# Expose port
EXPOSE 3000

# Start the server
CMD ["npm", "start"]