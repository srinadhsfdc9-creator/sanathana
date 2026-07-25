import 'dart:math';
import 'package:flutter/material.dart';

class AmbientParticlesBackground extends StatefulWidget {
  final Color particleColor;
  final int count;

  const AmbientParticlesBackground({
    super.key,
    this.particleColor = const Color(0xFFD4AF37), // Gold
    this.count = 35,
  });

  @override
  State<AmbientParticlesBackground> createState() =>
      _AmbientParticlesBackgroundState();
}

class _AmbientParticlesBackgroundState extends State<AmbientParticlesBackground>
    with SingleTickerProviderStateMixin {
  late List<_Particle> particles;
  late AnimationController _controller;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    particles = List.generate(widget.count, (index) => _Particle(_random));
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..addListener(() {
        _updateParticles();
        setState(() {});
      });
    _controller.repeat();
  }

  void _updateParticles() {
    for (var particle in particles) {
      particle.update();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _ParticlePainter(particles, widget.particleColor),
        size: Size.infinite,
      ),
    );
  }
}

class _Particle {
  double x;
  double y;
  double speedY;
  double speedX;
  double radius;
  double alpha;
  int alphaDirection;
  final Random random;

  _Particle(this.random)
      : x = random.nextDouble(),
        y = random.nextDouble(),
        speedY = 0.0002 + random.nextDouble() * 0.0006,
        speedX = (random.nextDouble() - 0.5) * 0.0002,
        radius = 0.5 + random.nextDouble() * 1.5,
        alpha = random.nextDouble(),
        alphaDirection = random.nextBool() ? 1 : -1;

  void update() {
    y -= speedY;
    x += speedX;

    if (y < -0.1) {
      y = 1.1;
      x = random.nextDouble();
    }

    alpha += 0.005 * alphaDirection;
    if (alpha >= 0.8) {
      alpha = 0.8;
      alphaDirection = -1;
    } else if (alpha <= 0.0) {
      alpha = 0.0;
      alphaDirection = 1;
      // Respawn when fully faded out sometimes for natural effect
      if (random.nextDouble() > 0.8) {
        y = 1.0 + random.nextDouble() * 0.2;
        x = random.nextDouble();
      }
    }
  }
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final Color color;

  _ParticlePainter(this.particles, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    for (var p in particles) {
      if (p.alpha <= 0) continue;
      final paint = Paint()
        ..color = color.withOpacity(p.alpha)
        ..style = PaintingStyle.fill
        ..maskFilter =
            const MaskFilter.blur(BlurStyle.normal, 1.5); // Glow effect

      canvas.drawCircle(
          Offset(p.x * size.width, p.y * size.height), p.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) => true;
}
