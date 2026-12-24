import 'package:flutter/material.dart';
import '../../data/bundled/bundled_education.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int? _selected;
  int _score = 0;
  bool _finished = false;

  void _next() {
    if (_index + 1 >= bundledQuizQuestions.length) {
      setState(() => _finished = true);
    } else {
      setState(() {
        _index++;
        _selected = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) {
      return Scaffold(
        appBar: AppBar(title: const Text('Safety Quiz Results')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Score: $_score / ${bundledQuizQuestions.length}',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Always maintain a safe distance from wild snakes and call 112 in any suspected bite.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () => setState(() {
                    _index = 0;
                    _selected = null;
                    _score = 0;
                    _finished = false;
                  }),
                  child: const Text('Retake Quiz'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final q = bundledQuizQuestions[_index];
    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz (${_index + 1}/${bundledQuizQuestions.length})'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(q.question,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...List.generate(q.options.length, (i) {
              final isSelected = _selected == i;
              return Card(
                child: ListTile(
                  selected: isSelected,
                  title: Text(q.options[i]),
                  onTap: _selected != null
                      ? null
                      : () {
                          setState(() {
                            _selected = i;
                            if (i == q.correctIndex) _score++;
                          });
                        },
                ),
              );
            }),
            if (_selected != null) ...[
              const SizedBox(height: 12),
              Text(
                _selected == q.correctIndex ? 'Correct!' : 'Not quite.',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(q.explanation),
              const Spacer(),
              FilledButton(
                onPressed: _next,
                child: Text(_index + 1 >= bundledQuizQuestions.length
                    ? 'Finish Quiz'
                    : 'Next Question'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
