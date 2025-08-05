#!/bin/bash

# Setup script for AI Medical Assistant Flutter App

echo "🏥 AI Medical Assistant Setup Script"
echo "=================================="

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter first."
    echo "Visit: https://docs.flutter.dev/get-started/install"
    exit 1
fi

echo "✅ Flutter is installed"

# Get dependencies
echo "📦 Installing dependencies..."
flutter pub get

# Check for .env file
if [ ! -f ".env" ]; then
    echo "❌ .env file not found!"
    echo "Please create a .env file with your Gemini API key:"
    echo "GEMINI_API_KEY=your_actual_api_key_here"
    exit 1
fi

# Check if API key is set
if grep -q "your_gemini_api_key_here" .env; then
    echo "⚠️  Please update your .env file with your actual Gemini API key"
    echo "Current .env contains placeholder text"
fi

# Run Flutter doctor
echo "🔍 Checking Flutter environment..."
flutter doctor

echo ""
echo "🚀 Setup complete! To run the app:"
echo "1. Make sure you have added your Gemini API key to .env file"
echo "2. Run: flutter run"
echo "3. Choose your target device (iOS, Android, Web, or Desktop)"
echo ""
echo "📱 For the best experience:"
echo "- iOS: Use iPhone/iPad simulator or device"
echo "- Android: Use Android emulator or device"
echo "- Web: Use Chrome browser"
echo "- Desktop: Native macOS app"
