import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to EduFree',
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Free education and support for rural kids!',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: ListView(
                    children: [
                      _buildFeatureCard(
                        context,
                        title: 'Free Video Lessons',
                        description: 'Learn with free, engaging video tutorials in your language.',
                        color: const Color(0xFFF97316), // Orange
                        imageUrl: 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Opening Free Video Lessons')),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildFeatureCard(
                        context,
                        title: 'Practice Quizzes',
                        description: 'Test your knowledge with free, fun quizzes daily.',
                        color: const Color(0xFF3B82F6), // Blue
                        imageUrl: 'https://plus.unsplash.com/premium_photo-1664047472774-12d0a7796c60?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTh8fHF1aXp6ZXN8ZW58MHx8MHx8fDA%3D',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Opening Practice Quizzes')),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildFeatureCard(
                        context,
                        title: 'Learning Progress',
                        description: 'Track your growth with free progress dashboards.',
                        color: const Color(0xFFEAB308), // Yellow
                        imageUrl: 'https://plus.unsplash.com/premium_photo-1723662020459-224a0a64418c?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8TGVhcm5pbmclMjBQcm9ncmVzc3xlbnwwfHwwfHx8MA%3D%3D',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Opening Learning Progress')),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildFeatureCard(
                        context,
                        title: 'Guided Meditation',
                        description: 'Stay focused with free mindfulness sessions.',
                        color: const Color(0xFF10B981), // Green
                        imageUrl: 'https://plus.unsplash.com/premium_photo-1683133518677-6125a05cda5b?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8R3VpZGVkJTIwTWVkaXRhdGlvbnxlbnwwfHwwfHx8MA%3D%3D',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Opening Guided Meditation')),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildFeatureCard(
                        context,
                        title: 'Community Help',
                        description: 'Connect with volunteer teachers and peers for free.',
                        color: const Color(0xFF8B5CF6), // Purple
                        imageUrl: 'https://plus.unsplash.com/premium_photo-1681841159115-0782e429a7ea?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mjd8fENvbW11bml0eSUyMEhlbHAlMjBraWRzfGVufDB8fDB8fHww',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Opening Community Help')),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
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