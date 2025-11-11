import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' show Random;

class GuidedMeditationTab extends StatelessWidget {
  const GuidedMeditationTab({super.key});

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
              'Guided Meditation',
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Stay calm and focused with free mindfulness sessions.',
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  _buildMeditationCard(
                    context,
                    title: 'Morning Calm',
                    description: 'Start your day with a peaceful mind.',
                    color: const Color(0xFF10B981),
                    imageUrl:
                        'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8bW9ybmluZ3xlbnwwfHwwfHx8MA%3D%3D',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MeditationTimerPage(
                            title: 'Morning Calm',
                            duration: Duration(minutes: 5),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildMeditationCard(
                    context,
                    title: 'Focus Boost',
                    description: 'Enhance concentration before studying.',
                    color: const Color(0xFF10B981),
                    imageUrl:
                        'https://plus.unsplash.com/premium_photo-1674081975809-ec3b522cf2be?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Nnx8Rm9jdXMlMjBCb29zdHxlbnwwfHwwfHx8MA%3D%3D',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MeditationTimerPage(
                            title: 'Focus Boost',
                            duration: Duration(minutes: 3),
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

  Widget _buildMeditationCard(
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

class MeditationTimerPage extends StatefulWidget {
  final String title;
  final Duration duration;

  const MeditationTimerPage({
    super.key,
    required this.title,
    required this.duration,
  });

  @override
  _MeditationTimerPageState createState() => _MeditationTimerPageState();
}

class _MeditationTimerPageState extends State<MeditationTimerPage> with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  late AnimationController _flowerController;
  Duration _timeRemaining = Duration.zero;
  bool _isRunning = false;
  bool _isCompleted = false;
  List<_Flower> _flowers = [];

  @override
  void initState() {
    super.initState();
    _timeRemaining = widget.duration;

    // Rotation animation for the ring
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );

    // Pulse animation for the background
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Flower falling animation controller
    _flowerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..addListener(_updateFlowers);

    if (_isRunning) {
      _startAnimations();
    }
  }

  void _startAnimations() {
    _rotationController.repeat();
    _pulseController.repeat(reverse: true);
    _flowerController.repeat();
    _spawnFlowers();
  }

  void _stopAnimations() {
    _rotationController.stop();
    _pulseController.stop();
    _flowerController.stop();
  }

  void _spawnFlowers() {
    if (_isRunning && mounted) {
      setState(() {
        _flowers.add(_Flower(
          x: Random().nextDouble() * MediaQuery.of(context).size.width,
          speed: Random().nextDouble() * 2 + 2,
          rotation: Random().nextDouble() * 2 * 3.14159,
        ));
      });
      Future.delayed(const Duration(milliseconds: 500), _spawnFlowers);
    }
  }

  void _updateFlowers() {
    setState(() {
      for (var flower in _flowers) {
        flower.y += flower.speed;
        flower.rotation += 0.05; // Gentle rotation for falling flowers
      }
      _flowers.removeWhere((flower) => flower.y > MediaQuery.of(context).size.height);
    });
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    _flowerController.dispose();
    super.dispose();
  }

  void _startPauseTimer() {
    if (_isRunning) {
      _stopAnimations();
      setState(() {
        _isRunning = false;
      });
    } else {
      _startAnimations();
      setState(() {
        _isRunning = true;
      });
      _startCountdown();
    }
  }

  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (_isRunning && mounted) {
        setState(() {
          if (_timeRemaining.inSeconds > 0) {
            _timeRemaining -= const Duration(seconds: 1);
            _startCountdown();
          } else {
            _isRunning = false;
            _isCompleted = true;
            _stopAnimations();
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: Text(
          widget.title,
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
        child: Stack(
          children: [
            // Falling flowers
            ..._flowers.map((flower) => Positioned(
                  left: flower.x,
                  top: flower.y,
                  child: Transform.rotate(
                    angle: flower.rotation,
                    child: Icon(
                      Icons.local_florist,
                      color: _getRandomFlowerColor(),
                      size: 30,
                    ),
                  ),
                )),
            Center(
              child: _isCompleted
                  ? _buildCompletionScreen(context)
                  : _buildTimerScreen(context),
            ),
          ],
        ),
      ),
    );
  }

  Color _getRandomFlowerColor() {
    final colors = [
      Colors.pinkAccent,
      Colors.yellowAccent,
      Colors.purpleAccent,
      Colors.blueAccent,
      Colors.redAccent,
    ];
    return colors[Random().nextInt(colors.length)];
  }

  Widget _buildTimerScreen(BuildContext context) {
    final minutes = _timeRemaining.inMinutes.toString().padLeft(2, '0');
    final seconds = (_timeRemaining.inSeconds % 60).toString().padLeft(2, '0');

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Time to Relax!',
          style: GoogleFonts.poppins(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [
              Shadow(
                color: Colors.white.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Stack(
          alignment: Alignment.center,
          children: [
            // Pulsing background circle
            AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: Container(
                    width: 240,
                    height: 240,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(0xFF10B981).withOpacity(0.4),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            // Rotating ring with sparkles
            AnimatedBuilder(
              animation: _rotationController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _rotationController.value * 2 * 3.14159,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 220,
                        height: 220,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF10B981),
                            width: 10,
                          ),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF10B981),
                              Color(0xFF34D399),
                              Color(0xFFF97316),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                      // Sparkle effects
                      Positioned(
                        top: 10,
                        child: Icon(Icons.star, color: Colors.yellowAccent, size: 20),
                      ),
                      Positioned(
                        bottom: 10,
                        child: Icon(Icons.star, color: Colors.yellowAccent, size: 20),
                      ),
                      Positioned(
                        left: 10,
                        child: Icon(Icons.star, color: Colors.yellowAccent, size: 20),
                      ),
                      Positioned(
                        right: 10,
                        child: Icon(Icons.star, color: Colors.yellowAccent, size: 20),
                      ),
                    ],
                  ),
                );
              },
            ),
            // Timer text
            Text(
              '$minutes:$seconds',
              style: GoogleFonts.poppins(
                fontSize: 56,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: Colors.white.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: _startPauseTimer,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF97316),
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 8,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _isRunning ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                _isRunning ? 'Pause' : 'Start',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCompletionScreen(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.local_florist,
          color: Color(0xFFEAB308),
          size: 120,
        ),
        const SizedBox(height: 16),
        Text(
          'Awesome Work!',
          style: GoogleFonts.poppins(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [
              Shadow(
                color: Colors.white.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'You completed your ${widget.title} session!',
          style: GoogleFonts.poppins(
            fontSize: 18,
            color: Colors.white70,
            textStyle: const TextStyle(fontStyle: FontStyle.italic),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF97316),
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 8,
          ),
          child: Text(
            'Back to Meditation',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class _Flower {
  double x;
  double y = 0;
  double speed;
  double rotation;

  _Flower({
    required this.x,
    required this.speed,
    required this.rotation,
  });
}