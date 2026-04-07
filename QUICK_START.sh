#!/bin/bash

# 🚌 PurpleBus-Style Bus Booking Platform - QUICK START

echo "🚀 Starting Bus Booking Platform..."
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Please install from https://nodejs.org"
    exit 1
fi

# Check if MongoDB is running (optional check)
echo "✅ Node.js found: $(node --version)"
echo ""

# Navigate to backend
echo "📁 Setting up Backend..."
cd travel-app/backend

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing backend dependencies..."
    npm install
fi

echo "✅ Backend ready!"
echo ""

# Navigate to frontend
echo "📁 Setting up Frontend..."
cd ../frontend

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing frontend dependencies..."
    npm install
fi

echo "✅ Frontend ready!"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎉 All setup complete!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "🚀 To start the application:"
echo ""
echo "Terminal 1 - Start Backend:"
echo "  cd travel-app/backend"
echo "  npm run dev"
echo ""
echo "Terminal 2 - Start Frontend:"
echo "  cd travel-app/frontend"
echo "  npm run dev"
echo ""
echo "🌐 Then open: http://localhost:3002"
echo ""
echo "👤 Test Login:"
echo "  Email: user@busapp.com"
echo "  Password: user123"
echo ""
echo "⚙️  Admin Login:"
echo "  Email: admin@busapp.com"
echo "  Password: admin123"
echo ""
