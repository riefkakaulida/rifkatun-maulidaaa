#!/bin/bash
# Welcome to LMS Flutter Application
# This file contains quick commands to get started

# Setup environment
echo "🚀 Setting up LMS Flutter Application..."
echo ""
echo "Prerequisites installed?"
echo "  - Flutter 3.0+ : flutter --version"
echo "  - Dart 2.17+ : dart --version"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
flutter pub get
echo "✅ Dependencies installed"
echo ""

# Check if web is enabled
echo "🌐 Enabling Flutter Web..."
flutter config --enable-web
echo "✅ Web enabled"
echo ""

# Run the application
echo "🎉 Starting application..."
echo "The app will open in Chrome..."
flutter run -d chrome

echo ""
echo "✅ Application running!"
echo "📚 For more info, read: README.md"
