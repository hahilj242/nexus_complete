import 'package:flutter/material.dart';
import '../../services/game_service.dart';

class WouldYouRatherScreen extends StatefulWidget {
  const WouldYouRatherScreen({Key? key}) : super(key: key);

  @override
  State<WouldYouRatherScreen> createState() => _WouldYouRatherScreenState();
}

class _WouldYouRatherScreenState extends State<WouldYouRatherScreen> {
  late Map<String, dynamic> gameData;
  final GameService gameService = GameService();

  @override
  void initState() {
    super.initState();
    gameData = gameService.initWouldYouRather();
  }

  @override
  Widget build(BuildContext context) {
    final currentQ = gameData['questions'][gameData['currentQuestion']];
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Would You Rather?'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'ጥያቄ ${gameData['currentQuestion'] + 1}/${gameData['questions'].length}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Card(
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  currentQ,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  gameData['user1Choice'] = 'Option A';
                  _nextQuestion();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text('አማራጭ ሀ'),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  gameData['user2Choice'] = 'Option B';
                  _nextQuestion();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text('አማራጭ ለ'),
            ),
          ],
        ),
      ),
    );
  }

  void _nextQuestion() {
    if (gameData['currentQuestion'] < gameData['questions'].length - 1) {
      setState(() {
        gameData['currentQuestion']++;
        gameData['user1Choice'] = null;
        gameData['user2Choice'] = null;
      });
    } else {
      _showResults();
    }
  }

  void _showResults() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ጨዋታ ተጠናቀቀ! 🎉'),
        content: const Text('ምርጫቹ ገምግሙ!'),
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
