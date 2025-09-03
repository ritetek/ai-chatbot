#!/bin/bash
echo "Starting PostgreSQL container..."
docker-compose up -d postgres

echo "Waiting for PostgreSQL to be ready..."
sleep 10

echo "Running database migrations..."
pnpm db:migrate

echo "Setup complete! You can now run: pnpm dev"
