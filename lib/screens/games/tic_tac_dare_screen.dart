import 'package:flutter/material.dart';
import '../../services/game_service.dart';

class TicTacDareScreen extends StatefulWidget {
  const TicTacDareScreen({Key? key}) : super(key: key);

  @override
  State<TicTacDareScreen> createState() => _TicTacDareScreenState();
}

class _TicTacDareScreenState extends State<TicTacDareScreen> {
  late Map<String, dynamic> gameData;
  final GameService gameService = GameService();

  @override
  void initState() {
    super.initState();
    gameData = gameService.initTicTacDare();
  }

  void _handleTap(int index) {
    if (gameData['board'][index] == '') {
      setState(() {
        gameData['board'][index] = gameData['currentPlayer'];
        gameData['currentPlayer'] = gameData['currentPlayer'] == 'X' ? 'O' : 'X';
        _checkWinner();
      });
    }
  }

  void _checkWinner() {
    final board = gameData['board'] as List;
    const winPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var pattern in winPatterns) {
      if (board[pattern[0]] != '' &&
          board[pattern[0]] == board[pattern[1]] &&
          board[pattern[1]] == board[pattern[2]]) {
        gameData['winner'] = board[pattern[0]];
        gameData['gameOver'] = true;
        _showWinnerDialog();
        break;
      }
    }

    if (!gameData['gameOver'] && !board.contains('')) {
      gameData['gameOver'] = true;
      _showDrawDialog();
    }
  }

  void _showWinnerDialog() {
    final dares = gameData['dares'] as List;
    final winner = gameData['winner'];
    final dare = dares[DateTime.now().millisecond % dares.length];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$winner አሸናፊ! 🎉'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('ድፍረት:'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.pink.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(dare, textAlign: TextAlign.center),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _resetGame();
            },
            child: const Text('እንደገና ጫወት'),
          ),
        ],
      ),
    );
  }

  void _showDrawDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ሰብስብ! 🤝'),
        content: const Text('ሁለቱም ጫወተዋል!'),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _resetGame();
            },
            child: const Text('እንደገና ጫወት'),
          ),
        ],
      ),
    );
  }

  void _resetGame() {
    setState(() {
      gameData = gameService.initTicTacDare();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tic-Tac-Dare'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'ተጫዋት: ${gameData['currentPlayer']}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(20),
            child: GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: 9,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => _handleTap(index),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.pink.shade100,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.pink, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        gameData['board'][index],
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: _resetGame,
            icon: const Icon(Icons.refresh),
            label: const Text('እንደገና ጀምር'),
          ),
        ],
      ),
    );
  }
}
