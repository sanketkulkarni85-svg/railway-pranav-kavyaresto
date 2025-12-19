#!/bin/sh
# simple start script for Railpack / deploy environments
# - installs backend deps and starts the backend server
# - keeps process in foreground
set -e

echo "[start.sh] Running start script"

if [ -d "Backend" ]; then
  cd Backend
  if [ -f package.json ]; then
    echo "[start.sh] Installing Backend dependencies (production)..."
    # prefer ci when lockfile present, fallback to install
    if [ -f package-lock.json ]; then
      npm ci --only=production || npm install --production
    else
      npm install --production
    fi

    echo "[start.sh] Starting Backend server..."
    # prefer `npm start` if defined, otherwise run node index.js
    if npm run | grep -q " start"; then
      npm run start
    else
      node index.js
    fi
  else
    echo "[start.sh] No Backend/package.json found - cannot start"
    exit 1
  fi
else
  echo "[start.sh] Backend directory not found"
  exit 1
fi
