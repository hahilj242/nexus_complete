import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/firebase_service.dart';
import '../utils/theme.dart';
import 'games/tic_tac_dare_screen.dart';
import 'games/trivia_screen.dart';
import 'games/pictionary_screen.dart';
import 'games/would_you_rather_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ውጣት'),
        content: const Text('ስርዓቱን ስታወጣ ተጠንቅቅ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ብቻ'),
          ),
          TextButton(
            onPressed: () async {
              await context.read<AuthService>().signOut();
              Navigator.pop(context);
            },
            child: const Text('ውጣት'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ውህደት - NEXUS'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildGamesTab(),
          _buildEmotionalTab(),
          _buildMemoriesTab(),
          _buildProfileTab(),
        ],
      ),
      bottomNavigationBar: TabBar(
        controller: _tabController,
        tabs: const [
          Tab(icon: Icon(Icons.games), text: 'ጨዋታ'),
          Tab(icon: Icon(Icons.favorite), text: 'ስሜት'),
          Tab(icon: Icon(Icons.image), text: 'ትዝታ'),
          Tab(icon: Icon(Icons.person), text: 'መገለጫ'),
        ],
      ),
    );
  }

  Widget _buildGamesTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'ጨዋታዎች',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _gameCard(
            'Tic-Tac-Dare',
            'ድፍረት ያለ ጨዋታ',
            Icons.close,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TicTacDareScreen()),
            ),
          ),
          _gameCard(
            'Couple\'s Trivia',
            'በጋራ እውቀት ማወቅ',
            Icons.lightbulb,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TriviaScreen()),
            ),
          ),
          _gameCard(
            'Pictionary',
            'ስሕተት የምግብር ጨዋታ',
            Icons.brush,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PictionaryScreen()),
            ),
          ),
          _gameCard(
            'Would You Rather',
            'ምርጫ ጨዋታ',
            Icons.help_center,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const WouldYouRatherScreen()),
            ),
          ),
          _gameCard(
            '20 Questions',
            '20 ጥያቄዎች',
            Icons.question_answer,
            () {},
          ),
          _gameCard(
            'Never Have I Ever',
            'አፉ ነገር',
            Icons.emoji_emotions,
            () {},
          ),
          _gameCard(
            'Speed Chat',
            'በመጀመሪያ ጊዜ ተናገር',
            Icons.chat_bubble,
            () {},
          ),
          _gameCard(
            'Memory Game',
            'ለታወሉ ጫወታ',
            Icons.memory,
            () {},
          ),
          _gameCard(
            'Word Chain',
            'ቃል ሕብረታ',
            Icons.abc,
            () {},
          ),
          _gameCard(
            'Riddles',
            'ሳሪ ጥያቄዎች',
            Icons.puzzle_outlined,
            () {},
          ),
        ],
      ),
    );
  }

  Widget _buildEmotionalTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'ስሜት እና ግልጽነት',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ዛሬ አንተ ስሜታቹ?',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    children: ['😊', '😢', '😍', '😤', '😴'].map((emoji) {
                      return ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('ስሜታቸው ተመዝግበሙ $emoji')),
                          );
                        },
                        child: Text(emoji, style: const TextStyle(fontSize: 20)),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ምስጢር ሊወደድ ነገር',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Show hidden wishes
                    },
                    icon: const Icon(Icons.visibility),
                    label: const Text('ምስጢሮች ታዩ'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemoriesTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'ትዝታዎች እና ህልሞች',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ታሪክ ማህደር',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Add memory
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('ታሪክ ጨምር'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'የጋራ ህልሞች',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Add bucket list item
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('ህልም ጨምር'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'መገለጫ',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ስሙ:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(context.read<AuthService>().currentUser?.displayName ?? 'Unknown'),
                  const SizedBox(height: 10),
                  const Text(
                    'ኢሜይል:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(context.read<AuthService>().currentUser?.email ?? 'Unknown'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _gameCard(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryColor, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }
}
