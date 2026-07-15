import 'dart:math';
import '../models/models.dart';

class GameService {
  final Random _random = Random();

  // Game questions database
  static const List<String> triviaQuestions = [
    "ኢትዮጵያ ብለን የምንጠራት ሃገር ከ_____ ዓመት በፊት ታወቀች",
    "ዓለም ከስብርባር የቶኖ ጡቅ ነው?",
    "በደረ ስፌቅ ያሉ ጥንታዊ ቀደስ ስፌቅን ያብራሩ",
    "ፎቶሲንተሲስ ምን ማለት ነው?",
    "የምዕራብ ሃገሮች የዚህ ሞገድ ዓለምኀቁ?",
  ];

  static const List<String> wouldYouRatherQuestions = [
    "ምስጢር ሊገነዝበህ ትወዳለህ ወይስ በቤተሰብ ውስጥ ሊታወቀህ?",
    "ሁል ጊዜ ሲታወቀህ አዎራ ትወዳለህ ወይስ ለምንም ሰው አታወቅም?",
    "በወደዱት ሃገር ውስጥ ምድር ትወዳለህ ወይስ ኢንተርኔት ሳይኖር ስቃይ ትበላ?",
    "ሙሉ ህይወት ልጅ ሳይሆን ትወዳለህ ወይስ በህይወት ኅብረት ታገኝ?",
  ];

  static const List<String> questionsAboutPartner = [
    "ፍቅረኛህ ለዚህ ጥያቄ ምን ይመልሳል ብለህ ታስባለህ?",
    "ፍቅረኛህ ዛሬ በስሜት ምን ነው ያቴ ብለህ ታስባለህ?",
    "ፍቅረኛህ በጣም ይወዳት ምን ነው ብለህ ታስባለህ?",
  ];

  static const List<String> riddles = [
    "በሉላ ውስጥ ዛሬ ምንድነው? (መልሱ: ቡደ)",
    "በመንገድ ላይ ሁለት ሰዎች ሙሉ ውስጡ ሦስተኛ ምንድነው?",
    "የሞተ ነገር ኩላሊ? (መልሱ: ጥንታዊ)",
  ];

  static const List<String> speedChallenges = [
    "የሆነ እቁዋሪ ይናገር",
    "ፍቅር ያለ ቃል ደግግ",
    "ብልህ ድግግሞሽ ይናገር",
  ];

  // 1. Tic-Tac-Dare
  Map<String, dynamic> initTicTacDare() {
    return {
      'board': ['', '', '', '', '', '', '', '', ''],
      'currentPlayer': 'X',
      'gameOver': false,
      'winner': null,
      'dares': _generateDares(),
    };
  }

  List<String> _generateDares() {
    return [
      "ዛሬ ማታ ወገኔ ራት ጋብዝ",
      "ፍቅር መልዕክት በድምጽ ላኪልኝ",
      "ከዚህ ምዕራፍ ወጥታ ደቅምስ ተመልክት",
      "በምን ከመጀመሪያ ነገር ወወወወወጣ",
    ];
  }

  // 2. Couple's Trivia
  Map<String, dynamic> initCoupleTrivia() {
    return {
      'currentQuestion': 0,
      'score1': 0,
      'score2': 0,
      'questions': triviaQuestions,
      'answered': false,
    };
  }

  // 3. Pictionary Live - Drawing game
  Map<String, dynamic> initPictionary() {
    final words = ['ፍቅር', 'ሞት', 'ዝናብ', 'ፍሬ', 'ምስጢር', 'ሞት'];
    return {
      'wordToGuess': words[_random.nextInt(words.length)],
      'currentGuess': '',
      'drawnPoints': [],
      'score1': 0,
      'score2': 0,
      'timeLeft': 60,
    };
  }

  // 4. Would You Rather
  Map<String, dynamic> initWouldYouRather() {
    return {
      'currentQuestion': 0,
      'questions': wouldYouRatherQuestions,
      'user1Choice': null,
      'user2Choice': null,
      'score1': 0,
      'score2': 0,
    };
  }

  // 5. 20 Questions
  Map<String, dynamic> init20Questions() {
    final items = ['ኢትዮጵያ', 'ስማ', 'ሮሞ', 'ፋሰ'];
    return {
      'secretItem': items[_random.nextInt(items.length)],
      'questionsAsked': 0,
      'maxQuestions': 20,
      'gameOver': false,
      'guessed': false,
    };
  }

  // 6. Never Have I Ever
  Map<String, dynamic> initNeverHaveIEver() {
    return {
      'statements': [
        'በፍቅር ውስጥ ፈሪዳ ተቅመጫ ሓደ',
        'ለ ለ ሰዎች ሰልዓ ፊት ዘራ ሓደ',
        'ንዋይ ሳገልግ ነገር ሓደ',
      ],
      'user1Score': 0,
      'user2Score': 0,
      'currentIndex': 0,
    };
  }

  // 7. Speed Chat
  Map<String, dynamic> initSpeedChat() {
    return {
      'topics': speedChallenges,
      'currentTopic': speedChallenges[_random.nextInt(speedChallenges.length)],
      'timeLimit': 30,
      'responses': [],
    };
  }

  // 8. Memory Game
  Map<String, dynamic> initMemoryGame() {
    final pairs = ['💕', '😍', '💑', '🎁', '🌹', '✨', '💝', '🎉'];
    final game = [...pairs, ...pairs];
    game.shuffle();
    return {
      'cards': game.asMap().entries.map((e) => {'id': e.key, 'value': e.value, 'flipped': false, 'matched': false}).toList(),
      'score1': 0,
      'score2': 0,
      'currentPlayer': 1,
    };
  }

  // 9. Word Chain
  Map<String, dynamic> initWordChain() {
    return {
      'words': [],
      'lastWord': '',
      'score1': 0,
      'score2': 0,
      'currentPlayer': 1,
    };
  }

  // 10. Riddles
  Map<String, dynamic> initRiddles() {
    return {
      'currentRiddle': 0,
      'riddles': riddles,
      'score1': 0,
      'score2': 0,
    };
  }

  // 11. True or False
  Map<String, dynamic> initTrueOrFalse() {
    return {
      'statements': [
        {'text': 'ኢትዮጵያ በ1886 በአዲስ አበባ ተዋወቀች', 'answer': true},
        {'text': 'ፍቅር በውሃ ታሟ ይባላል', 'answer': false},
      ],
      'score1': 0,
      'score2': 0,
      'currentIndex': 0,
    };
  }

  // Streaks - daily challenges
  Map<String, dynamic> initStreaks() {
    return {
      'streak': 0,
      'lastDate': DateTime.now(),
      'challenges': [
        'ፍቅር መልዕክት ሰጣት',
        'ሁለት ከሌላ ጀግና ጫወታ',
      ],
    };
  }

  // Update game score
  void updateGameScore(Map<String, dynamic> gameData, int player, int points) {
    if (player == 1) {
      gameData['score1'] = (gameData['score1'] ?? 0) + points;
    } else {
      gameData['score2'] = (gameData['score2'] ?? 0) + points;
    }
  }

  // Get random game suggestion
  String getRandomGameSuggestion() {
    final games = [
      'Tic-Tac-Dare ጨዋታ ጫወት',
      'Couples Trivia እውቀት መገመትንት',
      'Pictionary Drawing ስልክ',
      'Would You Rather ምርጫ ጨዋታ',
    ];
    return games[_random.nextInt(games.length)];
  }
}
