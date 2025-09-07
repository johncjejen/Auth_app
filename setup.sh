#!/bin/bash

echo "🚀 Setting up Full-Stack Authentication App"
echo "=========================================="

# Check if required tools are installed
echo "📋 Checking prerequisites..."

if ! command -v ruby &> /dev/null; then
    echo "❌ Ruby is not installed. Please install Ruby 3.2.2 or higher."
    exit 1
fi

if ! command -v rails &> /dev/null; then
    echo "❌ Rails is not installed. Please install Rails 8.x."
    exit 1
fi

if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 16+."
    exit 1
fi

if ! command -v psql &> /dev/null; then
    echo "❌ PostgreSQL is not installed. Please install PostgreSQL."
    exit 1
fi

echo "✅ All prerequisites are installed!"

# Setup Rails backend
echo ""
echo "🔧 Setting up Rails backend..."
cd auth_app

# Copy environment file
if [ ! -f .env ]; then
    cp env.example .env
    echo "📝 Created .env file. Please edit it with your database credentials and JWT secret."
fi

# Install gems
echo "📦 Installing Ruby gems..."
bundle install

# Setup database
echo "🗄️  Setting up database..."
rails db:create
rails db:migrate

echo "✅ Rails backend setup complete!"

# Setup React frontend
echo ""
echo "🔧 Setting up React frontend..."
cd ../auth_app_frontend

# Copy environment file
if [ ! -f .env ]; then
    cp env.example .env
    echo "📝 Created .env file for React app."
fi

# Install npm packages
echo "📦 Installing npm packages..."
npm install

echo "✅ React frontend setup complete!"

echo ""
echo "🎉 Setup complete!"
echo ""
echo "Next steps:"
echo "1. Edit auth_app/.env with your database credentials and JWT secret"
echo "2. Create an admin user in Rails console:"
echo "   cd auth_app && rails console"
echo "   User.create!(email: 'admin@example.com', password: 'password123', password_confirmation: 'password123', role: 'admin')"
echo ""
echo "3. Start the applications:"
echo "   Terminal 1: cd auth_app && rails server -p 3001"
echo "   Terminal 2: cd auth_app_frontend && npm start"
echo ""
echo "4. Visit http://localhost:3000 to access the application"
echo ""
echo "📚 See README.md for detailed documentation"
