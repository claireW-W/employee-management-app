#!/bin/bash

echo "=== Test Local Run (Without Docker) ==="
echo ""

echo "1. Starting backend..."
cd backend
dotnet restore
dotnet run &
BACKEND_PID=$!
cd ..

echo "Waiting for backend to start..."
sleep 5

echo "2. Starting frontend..."
npm install
npm start &
FRONTEND_PID=$!

echo ""
echo "Application started!"
echo "Frontend: http://localhost:4200"
echo "Backend: http://localhost:5024"
echo ""
echo "Press Ctrl+C to stop all services"

# Wait for user interrupt
trap "kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit" INT TERM
wait

