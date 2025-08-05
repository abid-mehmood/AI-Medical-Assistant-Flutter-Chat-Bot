# AI Medical Assistant

A Flutter-based chat application that uses Google's Gemini AI to provide medical guidance based on symptoms. This app serves as a preliminary consultation tool but is not a replacement for professional medical advice.

## Features

- 🩺 **Symptom Analysis**: Describe your symptoms and get AI-powered medical guidance
- 💬 **Chat Interface**: Easy-to-use chat interface for natural conversation
- ⚠️ **Safety First**: Built-in disclaimers and recommendations to consult healthcare professionals
- 🔄 **Real-time Responses**: Powered by Google's Gemini AI for intelligent responses
- 📱 **Cross-platform**: Works on Android, iOS, Web, and Desktop

## Screenshots

The app includes:
- Welcome screen with sample questions
- Chat interface with user and AI messages
- Loading indicators and error handling
- Clear disclaimers about medical advice

## Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Google Gemini API key

## Setup Instructions

### 1. Clone the Repository

```bash
git clone <your-repo-url>
cd ai_medical_assistant
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Get Gemini API Key

1. Go to [Google AI Studio](https://makersuite.google.com/)
2. Create a new project or select an existing one
3. Generate an API key for Gemini Pro
4. Copy the API key

### 4. Configure Environment Variables

1. Create a `.env` file in the root directory of the project
2. Open the `.env` file
3. Replace `your_gemini_api_key_here` with your actual API key:

```env
GEMINI_API_KEY=your_actual_api_key_here
```

### 5. Run the Application

```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── message.dart          # Message data model
├── providers/
│   └── chat_provider.dart    # State management for chat
├── screens/
│   └── chat_screen.dart      # Main chat interface
├── services/
│   └── gemini_service.dart   # Gemini API integration
└── widgets/
    └── message_bubble.dart   # Individual message UI component
```

## Key Components

### Models
- **Message**: Represents chat messages with user/AI identification

### Services
- **GeminiService**: Handles API communication with Google Gemini
- Includes medical-specific prompting for appropriate responses

### Providers
- **ChatProvider**: Manages chat state using Provider pattern
- Handles message sending, loading states, and error handling

### UI Components
- **ChatScreen**: Main interface with disclaimer, chat history, and input
- **MessageBubble**: Individual message display with user/AI styling
- **Welcome Screen**: Initial interface with sample questions

## Safety Features

- **Medical Disclaimers**: Prominent warnings about not replacing professional medical advice
- **Responsible AI Prompting**: Custom prompts that encourage seeking professional help
- **Emergency Guidance**: AI responses include when to seek immediate medical attention

## Usage

1. **Start a Conversation**: Type your symptoms in the input field
2. **Get AI Guidance**: Receive preliminary suggestions and recommendations
3. **Follow Safety Guidelines**: Always consult healthcare professionals for proper diagnosis
4. **Clear Chat**: Use the clear button to start a new conversation

## Important Disclaimers

⚠️ **This application is for informational purposes only and should not be used as a substitute for professional medical advice, diagnosis, or treatment.**

- Always consult with qualified healthcare professionals
- Seek immediate medical attention for emergencies
- This AI provides general guidance, not specific medical diagnoses
- Individual medical situations vary significantly

## Technical Details

- **Framework**: Flutter
- **State Management**: Provider
- **API**: Google Gemini Pro
- **HTTP Client**: dart:http
- **Environment Management**: flutter_dotenv

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is for educational and demonstration purposes.

## Support

For technical issues:
1. Check that your Gemini API key is correctly configured
2. Ensure you have a stable internet connection
3. Verify that the Gemini API is accessible in your region
4. Check the console for any error messages

## Future Enhancements

- [ ] Chat history persistence
- [ ] Multiple language support
- [ ] Voice input/output
- [ ] Integration with health databases
- [ ] Symptom tracking over time
- [ ] Emergency contact integration
