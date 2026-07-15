import 'package:flutter/material.dart';
import '../../services/game_service.dart';

class TriviaScreen extends StatefulWidget {
  const TriviaScreen({Key? key}) : super(key: key);

  @override
  State<TriviaScreen> createState() => _TriviaScreenState();
}

class _TriviaScreenState extends State<TriviaScreen> {
  late Map<String, dynamic> gameData;
  final GameService gameService = GameService();

  @override
  void initState() {
    super.initState();
    gameData = gameService.initCoupleTrivia();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Couple\'s Trivia'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'ጥያቄ ${gameData['currentQuestion'] + 1}/5',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      gameData['questions'][gameData['currentQuestion']],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ብቁ:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'መልስ ይተይቡ',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (gameData['currentQuestion'] < gameData['questions'].length - 1) {
                    gameData['currentQuestion']++;
                  } else {
                    _showFinalScore();
                  }
                });
              },
              child: const Text('ቀጣይ'),
            ),
          ],
        ),
      ),
    );
  }

  void _showFinalScore() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ጨዋታ ያጠናቀቀ! 🎉'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('ነጥብ 1: ${gameData['score1']}'),
            Text('ነጥብ 2: ${gameData['score2']}'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('ግልጥ'),
          ),
        ],
      ),
    );
  }
}
