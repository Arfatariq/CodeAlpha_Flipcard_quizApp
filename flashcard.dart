import 'package:flipcard_quiz_app/models/model.dart';
import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';

void main() {
  runApp(const MaterialApp(home: FlashCardApp()));
}

class FlashCardApp extends StatefulWidget {
  const FlashCardApp({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _FlashCardAppState createState() => _FlashCardAppState();
}

class _FlashCardAppState extends State<FlashCardApp> {
  List<FlashCard> flashCards = [
    FlashCard(question: 'What is Flutter?', answer: 'A UI toolkit by Google'),
    FlashCard(
        question: 'What is Dart?', answer: 'Programming language for Flutter'),
    FlashCard(
        question: 'Is Dart statically typed or dynamically typed?',
        answer: 'Statically typed'),
    FlashCard(
        question: 'What keyword is used to define a constant in Dart?',
        answer: 'const'),
    FlashCard(
        question: 'Which method is the entry point of a Dart program?',
        answer: 'main()'),
    FlashCard(
        question: 'How do you declare a variable in Dart?',
        answer: 'Using var, final, or const'),
    FlashCard(
        question: 'What does the async keyword indicate in Dart?',
        answer: 'That a function is asynchronous'),
    FlashCard(
        question: 'What is a Future in Dart?',
        answer:
            'Represents a potential value or error that will be available at some time'),
    FlashCard(
        question: 'What are Streams in Dart?',
        answer: 'A sequence of asynchronous events'),
    FlashCard(
        question: 'What is null safety in Dart?',
        answer: 'A feature to prevent null errors at runtime'),
  ];

  int currentIndex = 0;

  void nextCard() {
    if (currentIndex < flashCards.length - 1) {
      setState(() {
        currentIndex++;
      });
    }
  }

  void prevCard() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
    }
  }

  void addCard(String question, String answer) {
    setState(() {
      flashCards.add(FlashCard(question: question, answer: answer));
    });
  }

  void editCard(int index, String newQ, String newA) {
    setState(() {
      flashCards[index] = FlashCard(question: newQ, answer: newA);
    });
  }

  void deleteCard(int index) {
    setState(() {
      flashCards.removeAt(index);
      if (currentIndex >= flashCards.length) {
        currentIndex = flashCards.length - 1;
      }
    });
  }

  void showAddCardDialog() {
    String q = '';
    String a = '';
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Flash Card'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
            decoration: const InputDecoration(labelText: 'Question'),
            onChanged: (value) => q = value,
          ),
          TextField(
            decoration: const InputDecoration(labelText: 'Answer'),
            onChanged: (value) => a = value,
          ),
        ]),
        actions: [
          TextButton(
              onPressed: () {
                if (q.isNotEmpty && a.isNotEmpty) addCard(q, a);
                Navigator.pop(context);
              },
              child: const Text('Add')),
        ],
      ),
    );
  }

  void showEditCardDialog() {
    String q = flashCards[currentIndex].question;
    String a = flashCards[currentIndex].answer;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Flash Card'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
            decoration: const InputDecoration(labelText: 'Question'),
            controller: TextEditingController(text: q),
            onChanged: (value) => q = value,
          ),
          TextField(
            decoration: const InputDecoration(labelText: 'Answer'),
            controller: TextEditingController(text: a),
            onChanged: (value) => a = value,
          ),
        ]),
        actions: [
          TextButton(
              onPressed: () {
                if (q.isNotEmpty && a.isNotEmpty) editCard(currentIndex, q, a);
                Navigator.pop(context);
              },
              child: const Text('Update')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (flashCards.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Flash Cards"),
          backgroundColor: Colors.teal.shade700,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),
        body: const Center(
          child: Text(
            "No flash cards available",
            style: TextStyle(fontSize: 18),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.teal,
          onPressed: showAddCardDialog,
          child: const Icon(Icons.add),
        ),
      );
    }

    final card = flashCards[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("🧠 FlashCard Quiz"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 4,
      ),
      backgroundColor: const Color(0xFFF2F2F7),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FlipCard(
            front: cardFace(card.question, const Color(0xFF6A11CB), 'Question'),
            back: cardFace(card.answer, const Color(0xFF2575FC), 'Answer'),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: prevCard,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple.shade400,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: const Text("Previous"),
              ),
              ElevatedButton(
                onPressed: nextCard,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal.shade400,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: const Text("Next"),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: showEditCardDialog,
                icon: const Icon(Icons.edit, color: Colors.deepPurple),
                tooltip: 'Edit card',
              ),
              IconButton(
                onPressed: () => deleteCard(currentIndex),
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                tooltip: 'Delete card',
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: showAddCardDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget cardFace(String text, Color color, String label) {
    return Container(
      width: 320,
      height: 220,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.8), color.withOpacity(0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Center(
        child: Text(
          '$label:\n\n$text',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
