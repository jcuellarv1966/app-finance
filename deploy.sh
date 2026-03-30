#!/bin/bash

# Finance App Deployment Script for VPS
# Run this on your VPS (SSH into 62.72.8.25)

set -e

echo "🚀 Deploying Finance App..."

# Configuration
APP_NAME="app-finance"
CONTAINER_NAME="app-finance-frontend"
PORT=8080

# Supabase Configuration (verified working)
SUPABASE_URL="https://appfinance-supabase-557108-62-72-8-25.traefik.me"
SUPABASE_ANON_KEY="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3NzQ3NTE5NDcsImV4cCI6MTg5MzQ1NjAwMCwicm9sZSI6ImFub24iLCJpc3MiOiJzdXBhYmFzZSJ9.BJ2e2_ImPM-UmQ1-4ZFNQbFqwnPKUp0_Cf5ov6QXz0o"

# Stop and remove existing container
echo "📦 Stopping existing container..."
docker stop $CONTAINER_NAME 2>/dev/null || true
docker rm $CONTAINER_NAME 2>/dev/null || true

# Build the image
echo "🔨 Building Docker image..."
docker build \
  --build-arg VITE_SUPABASE_URL=$SUPABASE_URL \
  --build-arg VITE_SUPABASE_ANON_KEY=$SUPABASE_ANON_KEY \
  -t $CONTAINER_NAME \
  .

# Run the container
echo "🎯 Starting container on port $PORT..."
docker run -d \
  --name $CONTAINER_NAME \
  -p $PORT:80 \
  --restart unless-stopped \
  $CONTAINER_NAME

echo "✅ Deployment complete!"
echo "📍 App available at: http://62.72.8.25:$PORT"
echo ""
echo "To view logs: docker logs -f $CONTAINER_NAME"
echo "To stop: docker stop $CONTAINER_NAME"
