import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LearningProgressTab extends StatelessWidget {
  const LearningProgressTab({super.key});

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
              'Learning Progress',
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Track your learning journey for free!',
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  _buildProgressCard(
                    context,
                    title: 'Math Progress',
                    description: 'See your improvement in numbers and shapes.',
                    color: const Color(0xFFEAB308),
                    imageUrl:
                        'https://images.unsplash.com/photo-1508003937473-789a1839fd57?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8TWF0aCUyMFByb2dyZXNzfGVufDB8fDB8fHww',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProgressDetailsPage(
                            subject: 'Math',
                            weeklyProgress: [
                              WeeklyProgress(week: 1, completion: 80, quizScore: 85, achievedTrophy: true),
                              WeeklyProgress(week: 2, completion: 65, quizScore: 70, achievedTrophy: false),
                              WeeklyProgress(week: 3, completion: 90, quizScore: 95, achievedTrophy: true),
                              WeeklyProgress(week: 4, completion: 75, quizScore: 80, achievedTrophy: false),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildProgressCard(
                    context,
                    title: 'Science Progress',
                    description: 'Track your science learning milestones.',
                    color: const Color(0xFFEAB308),
                    imageUrl:
                        'https://plus.unsplash.com/premium_photo-1661398654054-159c724e4034?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8U2NpZW5jZSUyMFByb2dyZXNzfGVufDB8fDB8fHww',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProgressDetailsPage(
                            subject: 'Science',
                            weeklyProgress: [
                              WeeklyProgress(week: 1, completion: 70, quizScore: 75, achievedTrophy: false),
                              WeeklyProgress(week: 2, completion: 85, quizScore: 90, achievedTrophy: true),
                              WeeklyProgress(week: 3, completion: 60, quizScore: 65, achievedTrophy: false),
                              WeeklyProgress(week: 4, completion: 95, quizScore: 100, achievedTrophy: true),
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

  Widget _buildProgressCard(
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

class WeeklyProgress {
  final int week;
  final int completion; // Percentage (0-100)
  final int quizScore; // Score out of 100
  final bool achievedTrophy;

  const WeeklyProgress({
    required this.week,
    required this.completion,
    required this.quizScore,
    required this.achievedTrophy,
  });
}

class ProgressDetailsPage extends StatelessWidget {
  final String subject;
  final List<WeeklyProgress> weeklyProgress;

  const ProgressDetailsPage({
    super.key,
    required this.subject,
    required this.weeklyProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: Text(
          '$subject Progress',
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Weekly Progress',
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'See how far you\'ve come in $subject!',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: weeklyProgress.length,
                  itemBuilder: (context, index) {
                    final progress = weeklyProgress[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: _buildWeekCard(
                        context,
                        week: progress.week,
                        completion: progress.completion,
                        quizScore: progress.quizScore,
                        achievedTrophy: progress.achievedTrophy,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeekCard(
    BuildContext context, {
    required int week,
    required int completion,
    required int quizScore,
    required bool achievedTrophy,
  }) {
    return Card(
      color: const Color(0xFF1F1F1F),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Week $week',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                if (achievedTrophy)
                  const Icon(
                    Icons.emoji_events,
                    color: Color(0xFFEAB308),
                    size: 32,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Completion: $completion%',
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: completion / 100,
              backgroundColor: Colors.white10,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFEAB308)),
              minHeight: 8,
            ),
            const SizedBox(height: 12),
            Text(
              'Quiz Score: $quizScore/100',
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: quizScore / 100,
              backgroundColor: Colors.white10,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFF97316)),
              minHeight: 8,
            ),
          ],
        ),
      ),
    );
  }
}