import 'package:flutter/material.dart';

// I always start here. This sets up the whole app.
void main() {
  runApp(const MyApp());
}

// This is the root of our app. I decided on an earthy, adventurous theme.
// The teal and brown colors feel like maps and nature.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Hiding the debug banner just makes it feel cleaner.
      debugShowCheckedModeBanner: false,
      title: 'Adventure Log',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.teal, // A nice, rich color for the app bar.
        fontFamily: 'Roboto', // A clean, readable font.
      ),
      home: const AdventureLogScreen(),
    );
  }
}

// This is where the magic happens. I made it a StatefulWidget because the
// content on the screen needs to change as you log new adventures.
class AdventureLogScreen extends StatefulWidget {
  const AdventureLogScreen({super.key});

  @override
  State<AdventureLogScreen> createState() => _AdventureLogScreenState();
}

class _AdventureLogScreenState extends State<AdventureLogScreen> {
  // --- My Screen's "Memory" ---

  // I need a way to keep track of the text the user is typing.
  final _logEntryController = TextEditingController();

  // This will hold the last adventure entry to display it on the screen.
  String _lastLog = "Your latest adventure will appear here.";

  // Let's also keep count of how many adventures have been logged.
  int _adventureCount = 0;

  // --- What the Screen Can Do ---

  // This function is called when the "Log Adventure" button is pressed.
  void _logNewAdventure() {
    // We only do something if the user has actually written something.
    if (_logEntryController.text.isNotEmpty) {
      // setState is how you tell Flutter, "Hey, something changed! Redraw the screen."
      setState(() {
        _lastLog = _logEntryController.text;
        _adventureCount++;
        // I'm clearing the text field so it's ready for the next entry.
        _logEntryController.clear();
      });
      // This dismisses the keyboard after submitting, which is a nice user experience.
      FocusScope.of(context).unfocus();
    }
  }

  // It's important to clean up controllers when they're no longer needed.
  @override
  void dispose() {
    _logEntryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The AppBar is like the title bar of our app.
      appBar: AppBar(
        title: const Text('My Adventure Log'),
        elevation: 4.0, // A subtle shadow to lift it off the page.
      ),
      // I wrapped the body in a SingleChildScrollView. This is a lifesaver;
      // it means if the content gets too long (like when the keyboard pops up),
      // the user can scroll instead of getting an ugly overflow error.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        // The Column is our main workhorse for laying things out vertically.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- The Header Image ---
            // An image can really set the mood. I used a Container to style it.
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                // Using an image as the background for the container.
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&auto=format&fit=crop&w=1470'),
                  fit: BoxFit.cover, // This makes the image fill the box nicely.
                ),
              ),
            ),

            // A SizedBox is my favorite way to add some breathing room.
            const SizedBox(height: 25),

            // --- The Input Section ---
            const Text(
              "What's the latest?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // A Row lets me put the text field and the "send" button side-by-side.
            Row(
              children: [
                // I put the TextField in an Expanded widget so it takes up all
                // the available horizontal space.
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
                // An IconButton is perfect for a simple, compact action.
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.tealAccent),
                  iconSize: 30,
                  onPressed: _logNewAdventure,
                  tooltip: 'Log this entry',
                ),
              ],
            ),

            const SizedBox(height: 30),

            // --- The Last Log Display ---
            const Text(
              'Last Entry:',
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
            const SizedBox(height: 10),

            // Here's another Container, used to create a nice-looking display box.
            Container(
              width: double.infinity, // Make it stretch to fill the width.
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
                  // The text needs to be flexible, so it's wrapped in Expanded.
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

            // --- Action Buttons ---
            // Here's a showcase of different button types, but with meaningful labels.
            // A Wrap widget is great here because it will automatically move buttons
            // to the next line if there isn't enough space on small screens.
            Wrap(
              spacing: 12.0, // Space between buttons on the same line.
              runSpacing: 8.0, // Space between lines of buttons.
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
      // The FloatingActionButton is great for a primary, screen-wide action.
      // Here, it just shows a count of our adventures.
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // A SnackBar is a nice, temporary message at the bottom of the screen.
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