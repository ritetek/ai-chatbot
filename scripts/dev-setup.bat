@echo off
echo Starting PostgreSQL container...
docker-compose up -d postgres

echo Waiting for PostgreSQL to be ready...
timeout /t 10 /nobreak > nul

echo Running database migrations...
pnpm db:migrate

echo Setup complete! You can now run: pnpm dev
