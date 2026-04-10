import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Static flag to ensure animation only plays once
bool _hasPlayedAnimation = false;

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen>
    with TickerProviderStateMixin {
  late AnimationController _tractorController;
  late AnimationController _titleController;
  late AnimationController _buttonController;
  late AnimationController _bgController;
  late AnimationController _ropeController;

  late Animation<double> _tractorX;
  late Animation<double> _titleX;
  late Animation<double> _titleOpacity;
  late Animation<double> _buttonOpacity;
  late Animation<double> _buttonScale;
  late Animation<double> _ropeStretch;

  bool _showButtons = false;

  @override
  void initState() {
    super.initState();

    // Background animation (subtle)
    _bgController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat(reverse: true);

    // Tractor animation
    _tractorController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    // Title animation
    _titleController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Button animation
    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Rope stretch animation
    _ropeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    // Tractor moves from left to center, then to right
    _tractorX = Tween<double>(begin: -1.5, end: 1.5).animate(
      CurvedAnimation(parent: _tractorController, curve: Curves.easeInOut),
    );

    // Title slides in from left to center
    _titleX = Tween<double>(begin: -1.0, end: 0.0).animate(
      CurvedAnimation(parent: _titleController, curve: Curves.easeOutCubic),
    );

    _titleOpacity = CurvedAnimation(
      parent: _titleController,
      curve: const Interval(0.0, 1.0, curve: Curves.easeIn),
    );

    _buttonOpacity = CurvedAnimation(
      parent: _buttonController,
      curve: Curves.easeInOut,
    );

    _buttonScale = CurvedAnimation(
      parent: _buttonController,
      curve: Curves.elasticOut,
    );

    // Rope stretches as tractor pulls
    _ropeStretch = CurvedAnimation(
      parent: _ropeController,
      curve: Curves.easeInOut,
    );

    // Only start animation sequence if it hasn't played before
    if (!_hasPlayedAnimation) {
      _startAnimationSequence();
      _hasPlayedAnimation = true;
    } else {
      // If animation already played, show everything immediately
      _showButtons = true;
      _tractorController.value = 1.0;
      _titleController.value = 1.0;
      _ropeController.value = 1.0;
      _buttonController.value = 1.0;
    }
  }

  void _startAnimationSequence() async {
    // Tractor starts moving
    _tractorController.forward();
    
    // Wait for tractor to reach center, then start title animation
    await Future.delayed(const Duration(milliseconds: 1200));
    if (mounted) {
      _titleController.forward();
      _ropeController.forward();
    }
    
    // Wait for title to be visible, then show buttons
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() => _showButtons = true);
      _buttonController.forward();
    }
  }

  @override
  void dispose() {
    _tractorController.dispose();
    _titleController.dispose();
    _buttonController.dispose();
    _bgController.dispose();
    _ropeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: AnimatedBuilder(
        animation: _bgController,
        builder: (context, child) {
          final t = _bgController.value;
          final colors = [
            Color.lerp(const Color(0xFFE8F5E9), const Color(0xFFF1F8E9), t)!,
            Color.lerp(const Color(0xFFD0F8CE), const Color(0xFFC8E6C9), t)!,
            Color.lerp(const Color(0xFFA5D6A7), const Color(0xFF81C784), t)!,
            Color.lerp(const Color(0xFF66BB6A), const Color(0xFF4CAF50), t)!,
          ];
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: colors,
              ),
            ),
            child: child,
          );
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Column(
              children: [
                // Top bar with single login button and signup hint
                Row(
                  children: [
                    const Spacer(),
                    if (_showButtons) ...[
                      AnimatedBuilder(
                        animation: _buttonController,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _buttonScale.value,
                            child: FadeTransition(
                              opacity: _buttonOpacity,
                              child: child,
                            ),
                          );
                        },
                        child: _SingleAuthButton(
                          onLoginPressed: () => context.go('/login'),
                        ),
                      ),
                    ] else ...[
                      // Placeholder to maintain layout
                      const SizedBox(width: 200, height: 48),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                // Hero stage
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Professional static elements (no toggling)
                      _StaticElement(
                        icon: Icons.eco,
                        position: const Alignment(-0.85, -0.35),
                        color: Colors.green.shade600,
                        size: 32,
                      ),
                      _StaticElement(
                        icon: Icons.grass,
                        position: const Alignment(0.82, -0.15),
                        color: Colors.lightGreen.shade700,
                        size: 28,
                      ),
                      _StaticElement(
                        icon: Icons.water_drop,
                        position: const Alignment(-0.55, 0.05),
                        color: Colors.blue.shade400,
                        size: 30,
                      ),
                      _StaticElement(
                        icon: Icons.cloud,
                        position: const Alignment(0.55, -0.45),
                        color: Colors.grey.shade400,
                        size: 26,
                      ),
                      _StaticElement(
                        icon: Icons.agriculture,
                        position: const Alignment(-0.3, -0.25),
                        color: Colors.orange.shade600,
                        size: 34,
                      ),
                      _StaticElement(
                        icon: Icons.local_florist,
                        position: const Alignment(0.3, 0.15),
                        color: Colors.pink.shade400,
                        size: 30,
                      ),

                      // Rope connecting tractor to title
                      AnimatedBuilder(
                        animation: _ropeController,
                        builder: (context, child) {
                          return CustomPaint(
                            painter: RopePainter(
                              tractorX: _tractorX.value,
                              titleX: _titleX.value,
                              stretch: _ropeStretch.value,
                            ),
                            size: Size(size.width, size.height),
                          );
                        },
                      ),

                      // Tractor pulling the title
                      AnimatedBuilder(
                        animation: _tractorX,
                        builder: (context, child) {
                          return Align(
                            alignment: Alignment(_tractorX.value, 0.0),
                            child: Transform.rotate(
                              angle: _tractorX.value * 0.1, // Slight tilt for realism
                              child: const Icon(
                                Icons.agriculture,
                                size: 48,
                                color: Color(0xFF2E7D32),
                              ),
                            ),
                          );
                        },
                      ),

                      // App title being pulled in
                      AnimatedBuilder(
                        animation: _titleController,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(_titleX.value * size.width * 0.3, 0),
                            child: FadeTransition(
                              opacity: _titleOpacity,
                              child: child,
                            ),
                          );
                        },
                        child: _BrandTitle(size: size),
                      ),
                      
                      // Quick access buttons for public info
                      Positioned(
                        bottom: size.height * 0.25,
                        child: AnimatedBuilder(
                          animation: _buttonController,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: _buttonScale.value,
                              child: FadeTransition(
                                opacity: _buttonOpacity,
                                child: child,
                              ),
                            );
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _QuickAccessButton(
                                label: 'Schemes',
                                icon: Icons.campaign,
                                onPressed: () => context.go('/public-schemes'),
                              ),
                              const SizedBox(width: 16),
                              _QuickAccessButton(
                                label: 'Alerts',
                                icon: Icons.notifications_active,
                                onPressed: () => context.go('/public-alerts'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StaticElement extends StatelessWidget {
  final IconData icon;
  final Alignment position;
  final Color color;
  final double size;

  const _StaticElement({
    required this.icon,
    required this.position,
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: position,
      child: Icon(icon, color: color, size: size),
    );
  }
}

class _BrandTitle extends StatelessWidget {
  final Size size;
  const _BrandTitle({required this.size});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Main title with gradient
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF388E3C)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ).createShader(bounds),
          blendMode: BlendMode.srcIn,
          child: Text(
            'Rythu Connect',
            style: TextStyle(
              fontSize: size.width * 0.12,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.0,
              shadows: [
                Shadow(
                  offset: const Offset(2, 2),
                  blurRadius: 8,
                  color: Colors.black.withValues(alpha: 0.3),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Subtitle
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            'Connecting Farmers, Empowering Agriculture',
            style: TextStyle(
              color: Colors.green.shade800,
              fontSize: size.width * 0.035,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _SingleAuthButton extends StatelessWidget {
  final VoidCallback onLoginPressed;

  const _SingleAuthButton({required this.onLoginPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: onLoginPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: const Icon(Icons.login, size: 20),
        label: const Text(
          'Login',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class _QuickAccessButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _QuickAccessButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RopePainter extends CustomPainter {
  final double tractorX;
  final double titleX;
  final double stretch;

  RopePainter({
    required this.tractorX,
    required this.titleX,
    required this.stretch,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.brown.shade600
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    // Calculate rope positions
    final tractorPos = Offset(
      (tractorX + 1.5) * size.width / 3,
      size.height * 0.5,
    );
    
    final titlePos = Offset(
      (titleX + 1.0) * size.width * 0.3 + size.width * 0.5,
      size.height * 0.5,
    );

    // Draw rope with slight curve
    final path = Path();
    path.moveTo(tractorPos.dx, tractorPos.dy);
    
    // Add curve for realistic rope effect
    final controlPoint = Offset(
      (tractorPos.dx + titlePos.dx) / 2,
      tractorPos.dy - 20 * stretch,
    );
    
    path.quadraticBezierTo(
      controlPoint.dx,
      controlPoint.dy,
      titlePos.dx,
      titlePos.dy,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
