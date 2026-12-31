import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<_QuizQuestion> _questions = [
    _QuizQuestion(
      question: 'What is the safest immediate action during an earthquake if you are indoors?',
      options: [
        'Run outside immediately',
        'Use the elevator to reach the ground floor',
        'Drop, Cover, and Hold On under a sturdy table',
        'Stand near a glass window',
      ],
      correctIndex: 2,
      explanation: 'Most injuries happen from falling objects. Stay low, protect your head and neck, and wait until shaking stops.',
    ),
    _QuizQuestion(
      question: 'How much drinking water should you store per person per day for emergencies?',
      options: [
        '1 liter',
        '2 liters',
        '4 liters (about 1 gallon)',
        '10 liters',
      ],
      correctIndex: 2,
      explanation: 'Store at least 4 liters per person per day for at least 3 days, plus extra for hot weather or medical needs.',
    ),
    _QuizQuestion(
      question: 'What should you do when you encounter a flooded road?',
      options: [
        'Drive slowly through the water',
        'Turn around and avoid entering the floodwater',
        'Walk quickly along the edge',
        'Wait inside your parked car in the water',
      ],
      correctIndex: 1,
      explanation: 'Turn Around, Don\'t Drown. Just a few inches of moving water can knock you down or sweep a vehicle away.',
    ),
    _QuizQuestion(
      question: 'During a building fire, how should you evacuate safely?',
      options: [
        'Take the elevator for speed',
        'Stand upright and run through smoke',
        'Stay low under smoke and use the stairs',
        'Open every window on the way out',
      ],
      correctIndex: 2,
      explanation: 'Smoke rises, so cleaner air is near the floor. Never use elevators during a fire.',
    ),
    _QuizQuestion(
      question: 'What should you do during the calm "eye" of a cyclone?',
      options: [
        'Go outside to inspect roof damage',
        'Stay indoors—strong winds can return suddenly',
        'Drive to the beach to check the waves',
        'Open all doors and windows',
      ],
      correctIndex: 1,
      explanation: 'The eye of a cyclone is only a temporary calm. Wait for official all-clear announcements before going outside.',
    ),
    _QuizQuestion(
      question: 'Which number is the unified National Emergency helpline?',
      options: [
        '1000',
        '112',
        '555',
        '900',
      ],
      correctIndex: 1,
      explanation: '112 connects you to emergency police, fire, and medical assistance 24/7.',
    ),
  ];

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;
  late List<int?> _selectedAnswers = List<int?>.filled(_questions.length, null);

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      _selectedAnswers[_currentIndex] = index;
      if (index == _questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex + 1 < _questions.length) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
      _selectedAnswers = List<int?>.filled(_questions.length, null);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Preparedness Quiz')),
      body: SafeArea(
        child: _finished ? _buildResultsView(theme, colors) : _buildQuestionView(theme, colors),
      ),
    );
  }

  Widget _buildQuestionView(ThemeData theme, ColorScheme colors) {
    final question = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;
    final answered = _selectedOption != null;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${_questions.length}',
              style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              'Score: $_score',
              style: theme.textTheme.labelLarge?.copyWith(
                color: AppTheme.safeGreen,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: colors.surfaceContainerHighest,
          ),
        ),
        const SizedBox(height: 18),
        Card(
          color: colors.primaryContainer.withValues(alpha: 0.65),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Text(
              question.question,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: colors.onPrimaryContainer,
                height: 1.35,
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        ...List.generate(question.options.length, (index) {
          final isSelected = _selectedOption == index;
          final isCorrect = index == question.correctIndex;

          Color cardColor = colors.surface;
          Color borderColor = colors.outlineVariant;
          IconData trailingIcon = Icons.radio_button_unchecked;
          Color iconColor = colors.onSurfaceVariant;

          if (answered) {
            if (isCorrect) {
              cardColor = AppTheme.safeGreen.withValues(alpha: 0.12);
              borderColor = AppTheme.safeGreen;
              trailingIcon = Icons.check_circle;
              iconColor = AppTheme.safeGreen;
            } else if (isSelected) {
              cardColor = AppTheme.alertRed.withValues(alpha: 0.12);
              borderColor = AppTheme.alertRed;
              trailingIcon = Icons.cancel;
              iconColor = AppTheme.alertRed;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: borderColor, width: isSelected || (answered && isCorrect) ? 1.8 : 1),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => _selectOption(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          question.options[index],
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Icon(trailingIcon, color: iconColor, size: 22),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        if (answered) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.lightbulb_outline, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    question.explanation,
                    style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _nextQuestion,
            icon: Icon(_currentIndex + 1 < _questions.length ? Icons.arrow_forward : Icons.emoji_events_outlined),
            label: Text(_currentIndex + 1 < _questions.length ? 'Next Question' : 'See Results'),
          ),
        ],
      ],
    );
  }

  Widget _buildResultsView(ThemeData theme, ColorScheme colors) {
    final percent = ((_score / _questions.length) * 100).round();
    final message = percent >= 80
        ? 'Great job! You are well prepared for emergencies.'
        : percent >= 50
            ? 'Good effort! Review the safety guides to boost your score.'
            : 'Keep learning! Revisit the preparedness guides and try again.';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Card(
          color: colors.surface,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(Icons.emoji_events, size: 56, color: AppTheme.warningAmber),
                const SizedBox(height: 12),
                Text(
                  'Quiz Completed!',
                  style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(
                  '$_score / ${_questions.length} ($percent%)',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppTheme.safeGreen,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: _restartQuiz,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retake Quiz'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Answer Review & Explanations',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        ...List.generate(_questions.length, (i) {
          final q = _questions[i];
          final userAnswer = _selectedAnswers[i];
          final isRight = userAnswer == q.correctIndex;
          final accent = isRight ? AppTheme.safeGreen : AppTheme.alertRed;

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              color: colors.surface,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          isRight ? Icons.check_circle : Icons.cancel,
                          color: accent,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Q${i + 1}. ${q.question}',
                            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (!isRight && userAnswer != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          'Your answer: ${q.options[userAnswer]}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.alertRed,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    Text(
                      'Correct answer: ${q.options[q.correctIndex]}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.safeGreen,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Explanation: ${q.explanation}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _QuizQuestion {
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
