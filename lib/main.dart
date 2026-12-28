
import 'package:flutter/material.dart';
import 'database/database_helper.dart';

  Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DatabaseHelper.instance.insertDefaultFlashcardsIfEmpty();

  final savedCards = await DatabaseHelper.instance.getFlashcards();

  flashcards = savedCards;

  runApp(const FlashcardApp());
}


class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flashcard App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// HOME SCREEN







class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Future<void> refreshFlashcardCount() async {
  final updatedCards =
      await DatabaseHelper.instance.getFlashcards();

  if (!mounted) return;

  setState(() {
    flashcards = updatedCards;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FF),
      appBar: AppBar(
        title: const Text(
          'Flashcard App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF7F5FF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),

            const Text(
              'Hello, Learner! 👋',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Ready to improve your knowledge today?',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(20),
              ),
              child:  Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.style, color: Colors.white, size: 40),
                  SizedBox(height: 15),
                  Text(
                    'Your Flashcards',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'You have ${flashcards.length} flashcards to learn',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const FlashcardScreen(),
    ),
  );

  
},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Start Learning',
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton(
                onPressed: () async {
  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ManageFlashcardsScreen(),
    ),
  );
  await refreshFlashcardCount();
},


                child: const Text(
                  'Manage Flashcards',
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// Shared flashcard data

List<Map<String, dynamic>> flashcards = [];

// FLASHCARD SCREEN

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {

  int currentIndex = 0;
  bool showAnswer = false;



  void nextCard() {
    if (currentIndex < flashcards.length - 1) {
      setState(() {
        currentIndex++;
        showAnswer = false;
      });
    }
  }

  void previousCard() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        showAnswer = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FF),

      appBar: AppBar(
        title: const Text('Learning Cards'),
        backgroundColor: const Color(0xFFF7F5FF),
      ),

      body:flashcards.isEmpty
    ? const Center(
        child: Text(
          'No flashcards available!\nPlease add some flashcards.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey,
          ),
        ),
      ) : Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            Text(
              'Card ${currentIndex + 1} of ${flashcards.length}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            LinearProgressIndicator(
              value: (currentIndex + 1) / flashcards.length,
              color: Colors.deepPurple,
              backgroundColor: Colors.deepPurple.shade100,
            ),

            const SizedBox(height: 30),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Icon(
                        showAnswer
                            ? Icons.lightbulb
                            : Icons.help_outline,
                        size: 55,
                        color: Colors.white,
                      ),

                      const SizedBox(height: 25),

                      Text(
                        showAnswer ? 'ANSWER' : 'QUESTION',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        showAnswer
                            ? flashcards[currentIndex]['answer']!
                            : flashcards[currentIndex]['question']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    showAnswer = !showAnswer;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  showAnswer ? 'Show Question' : 'Show Answer',
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [

                Expanded(
                  child: OutlinedButton(
                    onPressed: currentIndex > 0
                        ? previousCard
                        : null,
                    child: const Text('Previous'),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton(
                    onPressed: currentIndex < flashcards.length - 1
                        ? nextCard
                        : null,
                    child: const Text('Next'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}

class ManageFlashcardsScreen extends StatefulWidget {
  const ManageFlashcardsScreen({super.key});

  @override
  State<ManageFlashcardsScreen> createState() =>
      _ManageFlashcardsScreenState();
}

class _ManageFlashcardsScreenState
    extends State<ManageFlashcardsScreen> {

  void openAddScreen() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddFlashcardScreen(),
      ),
    );

    if (result == true && mounted) {
      setState(() {});
    }
  }





Future<void> openEditScreen(int index) async {
  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => EditFlashcardScreen(index: index),
    ),
  );

  // Reload the latest flashcards from SQLite
  final updatedCards =
      await DatabaseHelper.instance.getFlashcards();

  if (!mounted) return;

  setState(() {
    flashcards = updatedCards;
  });
}





Future<void> deleteFlashcard(int index) async {
  final shouldDelete = await showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Delete Flashcard?'),
        content: const Text(
          'Are you sure you want to delete this flashcard?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      );
    },
  );

  if (shouldDelete != true) return;

  final id = flashcards[index]['id'] as int;

  await DatabaseHelper.instance.deleteFlashcard(id);

  // Reload the latest list from SQLite
  final updatedCards =
      await DatabaseHelper.instance.getFlashcards();

  if (!mounted) return;

  setState(() {
    flashcards = updatedCards;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Flashcard deleted successfully'),
    ),
  );
}







  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FF),

      appBar: AppBar(
        title: const Text('Manage Flashcards'),
        backgroundColor: const Color(0xFFF7F5FF),
      ),

      body:flashcards.isEmpty
    ? const Center(
        child: Text(
          'No flashcards yet!\nTap + to add your first flashcard.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey,
          ),
        ),
      ) : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: flashcards.length,

        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),

            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.deepPurple,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),

              title: Text(flashcards[index]['question']!),

              subtitle: Text(flashcards[index]['answer']!),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [

                  IconButton(
                    icon: const Icon(
                      Icons.edit,
                      color: Colors.blue,
                    ),
                    onPressed: () {
                      openEditScreen(index);
                    },
                  ),

                  IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      deleteFlashcard(index);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: openAddScreen,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}







  

      
   




class AddFlashcardScreen extends StatefulWidget {
  const AddFlashcardScreen({super.key});

  @override
  State<AddFlashcardScreen> createState() =>
      _AddFlashcardScreenState();
}

class _AddFlashcardScreenState
    extends State<AddFlashcardScreen> {

  final TextEditingController questionController =
      TextEditingController();

  final TextEditingController answerController =
      TextEditingController();






Future<void> saveFlashcard() async {
  String question = questionController.text.trim();
  String answer = answerController.text.trim();

  if (question.isEmpty || answer.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter both question and answer'),
      ),
    );
    return;
  }

  try {
    await DatabaseHelper.instance.insertFlashcard({
      'question': question,
      'answer': answer,
    });

    // Reload flashcards from SQLite
    final updatedCards =
        await DatabaseHelper.instance.getFlashcards();

    if (!mounted) return;

    flashcards = updatedCards;

    Navigator.pop(context, true);
  } catch (e) {
    debugPrint('Error saving flashcard: $e');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Failed to save flashcard'),
      ),
    );
  }
}


  @override
  void dispose() {
    questionController.dispose();
    answerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FF),

      appBar: AppBar(
        title: const Text('Add Flashcard'),
        backgroundColor: const Color(0xFFF7F5FF),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: questionController,
              decoration: const InputDecoration(
                labelText: 'Enter Question',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.help_outline),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: answerController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Enter Answer',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lightbulb_outline),
                alignLabelWithHint: true,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: saveFlashcard,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),

                child: const Text(
                  'Save Flashcard',
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class EditFlashcardScreen extends StatefulWidget {
  final int index;

  const EditFlashcardScreen({
    super.key,
    required this.index,
  });

  @override
  State<EditFlashcardScreen> createState() =>
      _EditFlashcardScreenState();
}

class _EditFlashcardScreenState
    extends State<EditFlashcardScreen> {

  late TextEditingController questionController;
  late TextEditingController answerController;

  @override
  void initState() {
    super.initState();

    questionController = TextEditingController(
      text: flashcards[widget.index]['question'],
    );

    answerController = TextEditingController(
      text: flashcards[widget.index]['answer'],
    );
  }

  




Future<void> updateFlashcard() async {
  String question = questionController.text.trim();
  String answer = answerController.text.trim();

  if (question.isEmpty || answer.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter both question and answer'),
      ),
    );
    return;
  }

  // Get the existing flashcard ID
  final id = flashcards[widget.index]['id'] as int;

  // Update the SQLite database
  await DatabaseHelper.instance.updateFlashcard(id, {
    'question': question,
    'answer': answer,
  });
  debugPrint('Flashcard updated successfully');

  // Update the app's list
  
  final updatedCards =
    await DatabaseHelper.instance.getFlashcards();

if (!mounted) return;

flashcards = updatedCards;

Navigator.pop(context, true);
}



  @override
  void dispose() {
    questionController.dispose();
    answerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FF),

      appBar: AppBar(
        title: const Text('Edit Flashcard'),
        backgroundColor: const Color(0xFFF7F5FF),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: questionController,
              decoration: const InputDecoration(
                labelText: 'Edit Question',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: answerController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Edit Answer',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: updateFlashcard,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),

                child: const Text('Update Flashcard'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}








