import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PracticeQuizzesTab extends StatelessWidget {
  const PracticeQuizzesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF121212),
            Color(0xFF2A2A2A),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Practice Quizzes',
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Test your knowledge with fun quizzes!',
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  _buildQuizCard(
                    context,
                    title: 'Math Quiz',
                    description: 'Challenge yourself with numbers and patterns.',
                    color: const Color(0xFF3B82F6),
                    imageUrl:
                        'https://plus.unsplash.com/premium_photo-1661901950213-5b8fdcfaab39?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8bWF0aHMlMjBxdWl6fGVufDB8fDB8fHww',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const QuizPage(
                            subject: 'Math',
                            questions: [
                              QuizQuestion(
                                question: 'What is 2 + 2?',
                                options: ['3', '4', '5', '6'],
                                correctAnswer: '4',
                              ),
                              QuizQuestion(
                                question: 'What is the square root of 16?',
                                options: ['2', '3', '4', '5'],
                                correctAnswer: '4',
                              ),
                              QuizQuestion(
                                question: 'What is 5 × 3?',
                                options: ['10', '15', '20', '25'],
                                correctAnswer: '15',
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildQuizCard(
                    context,
                    title: 'Science Quiz',
                    description: 'Explore fun facts about the world.',
                    color: const Color(0xFF3B82F6),
                    imageUrl:
                        'https://plus.unsplash.com/premium_photo-1661322813477-e7cf562bc100?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8U2NpZW5jZSUyMFF1aXp8ZW58MHx8MHx8fDA%3D',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const QuizPage(
                            subject: 'Science',
                            questions: [
                              QuizQuestion(
                                question: 'What is the chemical symbol for water?',
                                options: ['H2O', 'CO2', 'O2', 'N2'],
                                correctAnswer: 'H2O',
                              ),
                              QuizQuestion(
                                question: 'Which planet is closest to the Sun?',
                                options: ['Venus', 'Earth', 'Mercury', 'Mars'],
                                correctAnswer: 'Mercury',
                              ),
                              QuizQuestion(
                                question: 'What gas do plants absorb from the atmosphere?',
                                options: ['Oxygen', 'Nitrogen', 'Carbon Dioxide', 'Helium'],
                                correctAnswer: 'Carbon Dioxide',
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizCard(
    BuildContext context, {
    required String title,
    required String description,
    required Color color,
    required String imageUrl,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.network(
                imageUrl,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 150,
                  color: color.withOpacity(0.5),
                  child: const Icon(Icons.image_not_supported, color: Colors.white70),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final String correctAnswer;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}

class QuizPage extends StatefulWidget {
  final String subject;
  final List<QuizQuestion> questions;

  const QuizPage({super.key, required this.subject, required this.questions});

  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  String? _selectedAnswer;
  bool _isQuizCompleted = false;

  void _submitAnswer() {
    if (_selectedAnswer == widget.questions[_currentQuestionIndex].correctAnswer) {
      _score++;
    }
    setState(() {
      if (_currentQuestionIndex < widget.questions.length - 1) {
        _currentQuestionIndex++;
        _selectedAnswer = null;
      } else {
        _isQuizCompleted = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: Text(
          '${widget.subject} Quiz',
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF121212),
              Color(0xFF2A2A2A),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: _isQuizCompleted
              ? _buildResultScreen(context)
              : _buildQuestionScreen(context),
        ),
      ),
    );
  }

  Widget _buildQuestionScreen(BuildContext context) {
    final question = widget.questions[_currentQuestionIndex];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Question ${_currentQuestionIndex + 1} of ${widget.questions.length}',
          style: GoogleFonts.poppins(
            fontSize: 18,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          question.question,
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 24),
        ...question.options.map((option) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: RadioListTile<String>(
                title: Text(
                  option,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                value: option,
                groupValue: _selectedAnswer,
                onChanged: (value) {
                  setState(() {
                    _selectedAnswer = value;
                  });
                },
                activeColor: const Color(0xFFF97316),
              ),
            )),
        const Spacer(),
        ElevatedButton(
          onPressed: _selectedAnswer == null ? null : _submitAnswer,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF97316),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            _currentQuestionIndex == widget.questions.length - 1 ? 'Finish' : 'Next',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultScreen(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Quiz Completed!',
            style: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Your Score: $_score/${widget.questions.length}',
            style: GoogleFonts.poppins(
              fontSize: 24,
              color: const Color(0xFFF97316),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF97316),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Back to Quizzes',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}