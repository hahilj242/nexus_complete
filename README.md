# ውህደት - NEXUS
## Couples Interactive Entertainment & Connection Platform

### Overview
ውህደት (NEXUS) is a comprehensive Flutter application designed to strengthen relationships between couples through interactive games, emotional tracking, shared memories, and relationship building features.

### Features

#### 🎮 Game Arcade (11+ Games)
1. **Tic-Tac-Dare** - Classic tic-tac-toe with dares/rewards
2. **Couple's Trivia** - Knowledge testing with partner prediction questions
3. **Pictionary Live** - Real-time drawing and guessing game
4. **Would You Rather** - Choice-based game with comparison feature
5. **20 Questions** - Classic guessing game
6. **Never Have I Ever** - Statement-based game
7. **Speed Chat** - Quick response challenges
8. **Memory Game** - Pattern matching with emojis
9. **Word Chain** - Word association game
10. **Riddles** - Brain teaser questions
11. **True or False** - Statement verification game

#### 💕 Emotional & Intimacy Suite
- **Mood Syncer** - Daily mood tracking with partner insights
- **Hidden Wishes** - Private desire/fantasy sharing
- **Relationship Agreement** - Shared relationship guidelines
- **Daily Check-ins** - Emotional support prompts

#### 📸 Shared Memories
- **Digital Journal** - Photo, video, and text memory sharing
- **Bucket List** - Shared future dreams and goals
- **Streaks** - Daily connection challenges

#### 🔐 Security & Privacy
- AES-256 encryption for sensitive data
- Firebase Realtime Database for instant sync
- Secure authentication with Google Sign-In
- Content hashing for deduplication

### Technology Stack
- **Frontend**: Flutter + Dart
- **Backend**: Firebase (Realtime DB, Storage, Auth)
- **Database**: Firebase Realtime Database
- **Storage**: Firebase Cloud Storage
- **Authentication**: Firebase Auth + Google Sign-In
- **Encryption**: Crypto + PointyCastle

### Project Structure
```
nexus_complete/
├── lib/
│   ├── main.dart                 # Entry point
│   ├── firebase_options.dart     # Firebase configuration
│   ├── models/
│   │   └── models.dart          # Data models
│   ├── services/
│   │   ├── auth_service.dart    # Authentication
│   │   ├── firebase_service.dart # Database operations
│   │   └── game_service.dart    # Game logic
│   ├── screens/
│   │   ├── auth_screen.dart     # Login/Sign-up
│   │   ├── home_screen.dart     # Main dashboard
│   │   └── games/               # Game screens
│   ├── utils/
│   │   ├── theme.dart           # UI Theme
│   │   └── encryption.dart      # Security utilities
│   └── widgets/                 # Reusable components
├── android/
│   ├── app/
│   │   ├── build.gradle
│   │   ├── google-services.json # Firebase config
│   │   └── src/main/
│   │       └── AndroidManifest.xml
│   └── build.gradle
├── pubspec.yaml                 # Dependencies
└── README.md                     # This file
```

### Setup Instructions

#### Prerequisites
- Flutter SDK (2.19.0 or higher)
- Android SDK (API level 21+)
- Google account for Firebase
- AndroidIDE (if building on Android)

#### Installation

1. **Extract the ZIP file**
   ```bash
   unzip nexus_complete.zip
   cd nexus_complete
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - The `google-services.json` is already configured for project: `systemupdate-6f5de`
   - Package name: `com.android.core.service`
   - Ensure Firebase project has:
     - Realtime Database enabled
     - Cloud Storage enabled
     - Authentication (Email/Password & Google) enabled

4. **Build for Android**
   ```bash
   flutter build apk --release
   # or for debug
   flutter build apk --debug
   ```

5. **Using AndroidIDE**
   - Open AndroidIDE
   - Select "Import project"
   - Navigate to `nexus_complete` folder
   - Configure Gradle (use local gradle if offline)
   - Run `flutter pub get` in AndroidIDE terminal
   - Build using AndroidIDE's build system

### Firebase Setup

Your Firebase project is configured with:
- **Project ID**: systemupdate-6f5de
- **Database URL**: https://systemupdate-6f5de-default-rtdb.firebaseio.com
- **Storage Bucket**: systemupdate-6f5de.firebasestorage.app
- **API Key**: AIzaSyBTZ2hC31WUtRwkDAghXRJM4uuYgAu83XE

### Running the App

#### Development
```bash
flutter run
```

#### Debug Build
```bash
flutter run --debug
```

#### Release Build
```bash
flutter run --release
# or build APK
flutter build apk --release
```

### Key Features Explained

#### Real-time Multiplayer Games
- All games use Firebase Realtime Database for instant synchronization
- Players see updates as they happen
- No lag or delay in game state

#### Encryption
- Sensitive messages are encrypted using HMAC-SHA256
- Private wishes/fantasies are kept secure
- Content hash prevents duplication

#### Mood Tracking
- Daily mood logging (Happy, Sad, Excited, Tired, Stressed)
- 1-10 scale for mood intensity
- Partner insights based on mood patterns

#### Bucket List
- Set shared goals and dreams
- Track progress toward completion
- Celebrate milestones together

### Troubleshooting

#### Build Issues on AndroidIDE
1. Ensure Java 17+ is installed
2. Clear gradle cache: `rm -rf .gradle`
3. If offline: Use `--offline` flag
4. Check Firebase credentials in google-services.json

#### Firebase Connection Issues
1. Verify internet connection
2. Check Firebase console for project status
3. Ensure Realtime Database security rules allow access
4. Verify authentication is enabled

#### APK Installation Issues
1. Enable "Install from Unknown Sources" in Android settings
2. Uninstall previous version before installing new APK
3. Ensure minimum API level 21 (Android 5.0)

### User Manual

#### Getting Started
1. Launch the app
2. Create account or sign in with Google
3. Complete profile with name and photo
4. Connect with partner (via sharing invite code)

#### Playing Games
1. Navigate to "ጨዋታ" (Games) tab
2. Select desired game
3. Play in real-time with your partner
4. View scores and achievements

#### Tracking Emotions
1. Go to "ስሜት" (Emotions) tab
2. Select daily mood
3. Rate mood intensity (1-10)
4. Receive partner insights

#### Creating Memories
1. Navigate to "ትዝታ" (Memories) tab
2. Add photos, videos, or voice notes
3. Write description
4. Share with partner instantly

### API Reference

#### Game Service
```dart
// Initialize game
Map<String, dynamic> gameData = gameService.initTicTacDare();

// Update scores
gameService.updateGameScore(gameData, player, points);

// Get game suggestion
String suggestion = gameService.getRandomGameSuggestion();
```

#### Firebase Service
```dart
// Save user
await firebaseService.saveUser(user);

// Save memory
await firebaseService.saveMemory(memory);

// Get real-time updates
firebaseService.getGameSessionStream(sessionId);
```

### Performance Tips

1. **Reduce image quality** for faster uploads
2. **Limit game history** to last 100 sessions
3. **Enable offline mode** for single-player features
4. **Clear cache** periodically
5. **Use WiFi** for large file transfers

### Security Best Practices

1. Never share Firebase API keys
2. Change PIN regularly if used
3. Use strong passwords
4. Enable two-factor authentication on Google account
5. Regularly review app permissions

### Contributing

This is a personal/couple project. For modifications:
1. Keep feature set focused on relationship building
2. Maintain encryption standards
3. Test thoroughly before deployment
4. Document any new game additions

### License

This project is proprietary and intended for personal use by couples.

### Support

For issues or feature requests:
1. Check Firebase console for errors
2. Review logcat for debugging information
3. Verify all dependencies are installed
4. Ensure Firebase project is properly configured

### Version

- **App Version**: 1.0.0
- **Flutter Version**: 2.19.0+
- **Firebase SDK**: Latest

### Changelog

#### v1.0.0 (Initial Release)
- 11+ interactive games
- Emotional connection features
- Shared memories and bucket list
- Real-time synchronization
- Encryption support
- Google authentication

---

**ወደ እንቁላት ክትትል - ውህደት**
Build stronger connections with every game, every mood check-in, and every shared memory.

Made with ❤️ for couples who want to strengthen their bond digitally.
