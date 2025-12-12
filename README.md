# Anger Management App

A delightful SwiftUI + Skip mobile app for iOS and Android that helps users manage anger through pet care gamification, emotional self-regulation techniques, and AI-powered support.

## Features

- 🐱 **Pet Care & Gratitude Feeding**: Feed and care for your virtual pet (cat, dog, hamster, parrot) with gratitude practice
- 🎯 **Mood Check-ins**: Quick 1-10 mood tracking with visual feedback
- 🧘 **Emotional Regulation Techniques**: Comprehensive toolkit including:
  - Phone vibration on chest (vagus nerve stimulation)
  - Deep breathing exercises
  - Grounding techniques (5-4-3-2-1)
  - Progressive muscle relaxation
  - Body scanning
  - Affect labeling
  - Expressive writing/journaling
  - Pet petting with purring vibration
  - And more...
- 🤖 **AI-Powered Support**: Cloud AI (OpenAI/Claude) for personalized suggestions and cognitive reframing
- 🎮 **Gamification**: XP system, levels, achievements, streaks, and daily challenges
- 📊 **Progress Tracking**: Visual progress, mood calendar, incident logging

## Tech Stack

- **Frontend**: SwiftUI with Skip framework (iOS + Android)
- **Storage**: Core Data (iOS) / Room Database (Android via Skip)
- **AI**: OpenAI Swift SDK, Anthropic SDK
- **Animations**: SwiftUI animations + Lottie
- **Haptics**: Core Haptics

## Setup

1. Open the project in Xcode
2. Configure your API keys in Settings (OpenAI/Claude)
3. Build and run on iOS or Android (via Skip)

## Privacy

All data is stored locally on your device. API keys are encrypted using Keychain (iOS) / Keystore (Android). No cloud storage of personal data.

