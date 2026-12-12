import 'package:flutter/material.dart';

class Question {
  final String text;
  final List<String> options;
  final int answerIndex;
  const Question(this.text, this.options, this.answerIndex);

  // Same question with shuffled options; answerIndex follows the correct option.
  Question shuffled() {
    final opts = List.of(options)..shuffle();
    return Question(text, opts, opts.indexOf(options[answerIndex]));
  }
}

const questions = [
  Question('Which programming language does Flutter use?', [
    'Java',
    'Dart',
    'Swift',
    'Go',
  ], 1),
  Question('In Flutter, almost everything on screen is a...', [
    'Widget',
    'Activity',
    'Page',
    'Script',
  ], 0),
  Question('Which kind of widget can hold data that changes over time?', [
    'StatelessWidget',
    'StatefulWidget',
    'InheritedWidget',
    'Container',
  ], 1),
  Question('Which method tells Flutter to rebuild a StatefulWidget?', [
    'rebuild()',
    'refresh()',
    'setState()',
    'update()',
  ], 2),
  Question('Which widget lays its children out vertically?', [
    'Row',
    'Column',
    'Stack',
    'Wrap',
  ], 1),
  Question('Which widget places children on top of each other?', [
    'Column',
    'ListView',
    'Stack',
    'Expanded',
  ], 2),
  Question("Which file lists a Flutter project's dependencies?", [
    'pubspec.yaml',
    'package.json',
    'build.gradle',
    'Podfile',
  ], 0),
  Question('Which function is the entry point of a Dart program?', [
    'start()',
    'run()',
    'init()',
    'main()',
  ], 3),
  Question('Which widget gives a screen an app bar and a body?', [
    'Container',
    'Scaffold',
    'Padding',
    'Align',
  ], 1),
  Question('In Dart, what does the ? in "int? x" mean?', [
    'x can be null',
    'x is private',
    'x is constant',
    'x is optional to type',
  ], 0),
  Question('Which widget is used to show a scrollable list?', [
    'Column',
    'Row',
    'ListView',
    'Container',
  ], 2),
  Question('Which command creates a new Flutter project?', [
    'flutter create',
    'flutter new',
    'flutter init',
    'flutter start',
  ], 0),
  Question('Which widget adds empty space around its child?', [
    'Align',
    'Center',
    'Expanded',
    'Padding',
  ], 3),
  Question('Which widget is a raised, tappable button?', [
    'Text',
    'ElevatedButton',
    'Icon',
    'Image',
  ], 1),
  Question('Which Dart keyword creates a compile-time constant?', [
    'var',
    'final',
    'const',
    'dynamic',
  ], 2),
];

const quizLength = 10; // questions shown per attempt

// Pick a random 10 from the pool, with each question's options shuffled too.
List<Question> pickQuestions() => (List.of(
  questions,
)..shuffle()).take(quizLength).map((q) => q.shuffled()).toList();

void main() => runApp(
  MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
    home: const QuizPage(),
  ),
);

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int index = 0, score = 0;
  int? selected;
  List<Question> qs = pickQuestions(); // the 10 questions for this attempt

  void choose(int i) => setState(() {
    selected = i;
    if (i == qs[index].answerIndex) score++;
  });

  void go(int to) => setState(() {
    index = to;
    selected = null;
    if (to == 0) {
      score = 0;
      qs = pickQuestions();
    }
  });

  @override
  Widget build(BuildContext context) {
    final total = qs.length;
    if (index >= total) {
      final p = score / total;
      final msg = p == 1
          ? 'Perfect score! Brilliant!'
          : p >= 0.7
          ? 'Great job!'
          : p >= 0.4
          ? 'Good effort. Try again to improve!'
          : 'Keep practising, you will get there!';
      return Scaffold(
        appBar: AppBar(title: const Text('Results')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.emoji_events, size: 80, color: Colors.amber),
                const SizedBox(height: 16),
                Text(
                  'Score: $score / $total',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  msg,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () => go(0),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try again'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final q = qs[index];
    final answered = selected != null;
    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${index + 1} of $total'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: Text('Score: $score')),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(value: (index + 1) / total, minHeight: 8),
            const SizedBox(height: 24),
            Text(
              q.text,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            for (var i = 0; i < q.options.length; i++)
              Card(
                color: !answered
                    ? null
                    : i == q.answerIndex
                    ? Colors.green.shade100
                    : i == selected
                    ? Colors.red.shade100
                    : null,
                child: ListTile(
                  title: Text(q.options[i]),
                  trailing: !answered
                      ? null
                      : i == q.answerIndex
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : i == selected
                      ? const Icon(Icons.cancel, color: Colors.red)
                      : null,
                  onTap: answered ? null : () => choose(i),
                ),
              ),
            const Spacer(),
            if (answered)
              FilledButton(
                onPressed: () => go(index + 1),
                child: Text(index == total - 1 ? 'See results' : 'Next'),
              ),
          ],
        ),
      ),
    );
  }
}
