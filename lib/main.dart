import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Adventure Log',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.teal,
        fontFamily: 'Roboto',
      ),
      home: const AdventureLogScreen(),
    );
  }
}

class AdventureLogScreen extends StatefulWidget {
  const AdventureLogScreen({super.key});

  @override
  State<AdventureLogScreen> createState() => _AdventureLogScreenState();
}

class _AdventureLogScreenState extends State<AdventureLogScreen> {
  final _logEntryController = TextEditingController();
  String _lastLog = "Your latest adventure will appear here.";
  int _adventureCount = 0;

  void _logNewAdventure() {
    if (_logEntryController.text.isNotEmpty) {
      setState(() {
        _lastLog = _logEntryController.text;
        _adventureCount++;
        _logEntryController.clear();
      });
      FocusScope.of(context).unfocus();
    }
  }

  @override
  void dispose() {
    _logEntryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Adventure Log'),
        elevation: 4.0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&auto=format&fit=crop&w=1470'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              "What's the latest?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _logEntryController,
                    decoration: const InputDecoration(
                      hintText: 'Discovered a hidden waterfall...',
                      border: OutlineInputBorder(),
                      labelText: 'Log Entry',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.tealAccent),
                  iconSize: 30,
                  onPressed: _logNewAdventure,
                  tooltip: 'Log this entry',
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Text(
              'Last Entry:',
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white24),
              ),
              child: Row(
                children: [
                  const Icon(Icons.history, color: Colors.white54, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _lastLog,
                      style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Wrap(
              spacing: 12.0,
              runSpacing: 8.0,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.photo_library),
                  label: const Text('View Gallery'),
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Share'),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('Read older entries'),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('You have logged $_adventureCount adventures! Keep exploring!'),
              backgroundColor: Colors.teal,
            ),
          );
        },
        tooltip: 'Show Adventure Count',
        child: const Icon(Icons.explore),
      ),
    );
  }
}
