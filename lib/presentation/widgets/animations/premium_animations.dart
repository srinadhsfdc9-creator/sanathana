import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:sanatana_darshan/core/theme/app_colors.dart';

// -------------------------------------------------------------
// 1. Antigravity Floating Card Wrapper
// -------------------------------------------------------------
class FloatingCardWrapper extends StatefulWidget {
  final Widget child;
  final int index;
  final double travelDistance;

  const FloatingCardWrapper({
    super.key,
    required this.child,
    this.index = 0,
    this.travelDistance = 6.0,
  });

  @override
  State<FloatingCardWrapper> createState() => _FloatingCardWrapperState();
}

class _FloatingCardWrapperState extends State<FloatingCardWrapper>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // Offset duration based on index for natural, staggered floating motion
    final durationMs = 3500 + (widget.index * 350) % 1500;
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: durationMs),
    );

    // Add random delay start so all cards don't start at once
    Future.delayed(Duration(milliseconds: (widget.index * 200) % 1000), () {
      if (mounted) {
        _controller.repeat(reverse: true);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        // Evaluate sine wave: sin(progress * 2 * pi)
        final sineValue = math.sin(_controller.value * 2 * math.pi);
        final offset = sineValue * widget.travelDistance;
        return Transform.translate(
          offset: Offset(0, offset),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

// -------------------------------------------------------------
// 2. 3D Temple Card Interaction (Tilt & Reflective Gold Highlight)
// -------------------------------------------------------------
class TiltCardWrapper extends StatefulWidget {
  final Widget child;
  final double maxTiltAngle;

  const TiltCardWrapper({
    super.key,
    required this.child,
    this.maxTiltAngle = 0.12, // in radians
  });

  @override
  State<TiltCardWrapper> createState() => _TiltCardWrapperState();
}

class _TiltCardWrapperState extends State<TiltCardWrapper>
    with SingleTickerProviderStateMixin {
  late final AnimationController _resetController;
  late Animation<double> _tiltXAnimation;
  late Animation<double> _tiltYAnimation;

  double _tiltX = 0.0;
  double _tiltY = 0.0;
  Offset? _localTouchPos;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _resetController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _tiltXAnimation = Tween<double>(begin: 0.0, end: 0.0).animate(
      CurvedAnimation(parent: _resetController, curve: Curves.easeOutBack),
    );
    _tiltYAnimation = Tween<double>(begin: 0.0, end: 0.0).animate(
      CurvedAnimation(parent: _resetController, curve: Curves.easeOutBack),
    );
  }

  @override
  void dispose() {
    _resetController.dispose();
    super.dispose();
  }

  void _onPointerMove(PointerEvent event, BoxConstraints constraints) {
    if (_resetController.isAnimating) {
      _resetController.stop();
    }

    final width = constraints.maxWidth;
    final height = constraints.maxHeight;

    // Local touch coordinate relative to center of widget
    final localX = event.localPosition.dx;
    final localY = event.localPosition.dy;

    // Normalized coordinate between -1.0 and 1.0
    final normalizedX = (localX / (width / 2)) - 1.0;
    final normalizedY = (localY / (height / 2)) - 1.0;

    setState(() {
      _isHovered = true;
      _localTouchPos = event.localPosition;
      // Y tilt depends on X coordinates, X tilt depends on Y coordinates
      _tiltX = -normalizedY * widget.maxTiltAngle;
      _tiltY = normalizedX * widget.maxTiltAngle;
    });
  }

  void _onPointerUp() {
    _tiltXAnimation = Tween<double>(begin: _tiltX, end: 0.0).animate(
      CurvedAnimation(parent: _resetController, curve: Curves.easeOutBack),
    )..addListener(() {
        setState(() {
          _tiltX = _tiltXAnimation.value;
        });
      });

    _tiltYAnimation = Tween<double>(begin: _tiltY, end: 0.0).animate(
      CurvedAnimation(parent: _resetController, curve: Curves.easeOutBack),
    )..addListener(() {
        setState(() {
          _tiltY = _tiltYAnimation.value;
        });
      });

    setState(() {
      _isHovered = false;
      _localTouchPos = null;
    });

    _resetController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return MouseRegion(
          onExit: (_) => _onPointerUp(),
          child: Listener(
            onPointerDown: (e) => _onPointerMove(e, constraints),
            onPointerMove: (e) => _onPointerMove(e, constraints),
            onPointerUp: (_) => _onPointerUp(),
            onPointerCancel: (_) => _onPointerUp(),
            child: AnimatedBuilder(
              animation: _resetController,
              builder: (context, child) {
                return Transform(
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0015) // Perspective parameter
                    ..rotateX(_tiltX)
                    ..rotateY(_tiltY),
                  alignment: FractionalOffset.center,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      child!,
                      // Dynamic reflective gold edge highlight overlay when hovered
                      if (_isHovered && _localTouchPos != null)
                        Positioned.fill(
                          child: IgnorePointer(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.transparent,
                                  width: 1.5,
                                ),
                                gradient: RadialGradient(
                                  center: Alignment(
                                    (_localTouchPos!.dx /
                                            (constraints.maxWidth / 2)) -
                                        1.0,
                                    (_localTouchPos!.dy /
                                            (constraints.maxHeight / 2)) -
                                        1.0,
                                  ),
                                  radius: 0.8,
                                  colors: [
                                    AppColors.goldLight.withAlpha(128),
                                    Colors.transparent,
                                  ],
                                  stops: const [0.0, 1.0],
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
              child: widget.child,
            ),
          ),
        );
      },
    );
  }
}

// -------------------------------------------------------------
// 3. Golden Divine Particle Engine
// -------------------------------------------------------------
class DivineParticleEngine extends StatefulWidget {
  final Widget child;
  final int count;

  const DivineParticleEngine({
    super.key,
    required this.child,
    this.count = 25,
  });

  @override
  State<DivineParticleEngine> createState() => _DivineParticleEngineState();
}

class _DivineParticleEngineState extends State<DivineParticleEngine>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final List<_Particle> _particles = [];
  math.Random random = math.Random();

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick)..start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_particles.isEmpty) {
      final size = MediaQuery.of(context).size;
      for (int i = 0; i < widget.count; i++) {
        _particles.add(_Particle.random(size, random));
      }
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  void _onTick(Duration elapsed) {
    if (!mounted) return;
    final size = MediaQuery.of(context).size;
    setState(() {
      for (final p in _particles) {
        p.update(size, random);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Wrap particle painter in RepaintBoundary to avoid repainting child tree
        RepaintBoundary(
          child: CustomPaint(
            painter: _ParticlePainter(_particles),
            child: Container(),
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _Particle {
  double x = 0.0;
  double y = 0.0;
  double size = 0.0;
  double speedX = 0.0;
  double speedY = 0.0;
  double alpha = 0.0;
  double angle = 0.0;

  _Particle.random(Size bounds, math.Random r) {
    x = r.nextDouble() * bounds.width;
    y = r.nextDouble() * bounds.height;
    size = r.nextDouble() * 2.5 + 1.0;
    speedX = (r.nextDouble() - 0.5) * 0.4;
    speedY = -(r.nextDouble() * 0.5 + 0.2); // Float upwards
    alpha = r.nextDouble() * 0.6 + 0.2;
    angle = r.nextDouble() * 2 * math.pi;
  }

  void update(Size bounds, math.Random r) {
    x += speedX + math.sin(angle) * 0.05;
    y += speedY;
    angle += 0.02;

    // Wrap around bounds
    if (x < -10) x = bounds.width + 10;
    if (x > bounds.width + 10) x = -10;
    if (y < -10) {
      y = bounds.height + 10;
      x = r.nextDouble() * bounds.width;
    }
  }
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  _ParticlePainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.goldLight
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5);

    for (final p in particles) {
      paint.color = AppColors.goldLight.withOpacity(p.alpha);
      canvas.drawCircle(Offset(p.x, p.y), p.size, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) => true;
}

// -------------------------------------------------------------
// 4. Sacred Parallax Background
// -------------------------------------------------------------
class SacredParallaxBackground extends StatefulWidget {
  final Widget child;
  final ScrollController scrollController;

  const SacredParallaxBackground({
    super.key,
    required this.child,
    required this.scrollController,
  });

  @override
  State<SacredParallaxBackground> createState() =>
      _SacredParallaxBackgroundState();
}

class _SacredParallaxBackgroundState extends State<SacredParallaxBackground> {
  double _scrollOffset = 0.0;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    if (mounted) {
      setState(() {
        _scrollOffset = widget.scrollController.offset;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        // Parallax Layer 1: Background Silhouette (Temple Outline / Mandala)
        Positioned(
          top: -_scrollOffset * 0.15 + (screenHeight * 0.3),
          right: -40,
          child: Opacity(
            opacity: 0.03, // subtle watermark
            child: const Icon(
              Icons.temple_hindu,
              size: 300,
              color: AppColors.gold,
            ),
          ),
        ),
        // Parallax Layer 2: Om Symbol shifting independently
        Positioned(
          top: -_scrollOffset * 0.3 + 120,
          left: -60,
          child: Opacity(
            opacity: 0.04,
            child: const Text(
              'ॐ',
              style: TextStyle(
                fontSize: 250,
                color: AppColors.goldLight,
                fontFamily: 'NotoSerifDevanagari',
              ),
            ),
          ),
        ),
        widget.child,
      ],
    );
  }
}

// -------------------------------------------------------------
// 5. Magnetic Wrapper (Proximity Attraction Effect)
// -------------------------------------------------------------
class MagneticWrapper extends StatefulWidget {
  final Widget child;
  const MagneticWrapper({super.key, required this.child});

  @override
  State<MagneticWrapper> createState() => _MagneticWrapperState();
}

class _MagneticWrapperState extends State<MagneticWrapper>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  Offset _magneticOffset = Offset.zero;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _onHover(PointerEvent event, BoxConstraints constraints) {
    final center = Offset(constraints.maxWidth / 2, constraints.maxHeight / 2);
    final touchPos = event.localPosition;

    // Vector from center of button to pointer position
    final deltaX = touchPos.dx - center.dx;
    final deltaY = touchPos.dy - center.dy;

    // Attraction force (pull 25% of the distance max 12px)
    final pullX = (deltaX * 0.22).clamp(-10.0, 10.0);
    final pullY = (deltaY * 0.22).clamp(-10.0, 10.0);

    setState(() {
      _magneticOffset = Offset(pullX, pullY);
    });
  }

  void _onExit() {
    final startOffset = _magneticOffset;
    late final Animation<Offset> anim;
    anim = Tween<Offset>(begin: startOffset, end: Offset.zero).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutBack),
    );
    anim.addListener(() {
      setState(() {
        _magneticOffset = anim.value;
      });
    });
    _animController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return MouseRegion(
          onHover: (e) => _onHover(e, constraints),
          onExit: (_) => _onExit(),
          child: Transform.translate(
            offset: _magneticOffset,
            child: widget.child,
          ),
        );
      },
    );
  }
}

// -------------------------------------------------------------
// 6. FlipSlokaCard (3D Flip Animation with Gold Shimmer)
// -------------------------------------------------------------
class FlipSlokaCard extends StatefulWidget {
  final Widget front;
  final Widget back;

  const FlipSlokaCard({
    super.key,
    required this.front,
    required this.back,
  });

  @override
  State<FlipSlokaCard> createState() => _FlipSlokaCardState();
}

class _FlipSlokaCardState extends State<FlipSlokaCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _showFront = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void toggleCard() {
    if (_showFront) {
      _controller.forward().then((_) => setState(() => _showFront = false));
    } else {
      _controller.reverse().then((_) => setState(() => _showFront = true));
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: toggleCard,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final transformVal = _controller.value * math.pi;
          // Determine if we show front or back widget
          final isFront = transformVal < math.pi / 2;

          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // perspective
              ..rotateY(transformVal),
            alignment: Alignment.center,
            child: Stack(
              children: [
                // Reverse rotation on the back widget so content is not mirrored
                isFront
                    ? widget.front
                    : Transform(
                        transform: Matrix4.identity()..rotateY(math.pi),
                        alignment: Alignment.center,
                        child: widget.back,
                      ),
                // Shimmer Overlay during transition sweep
                if (_controller.value > 0.1 && _controller.value < 0.9)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin:
                              Alignment(-2.0 + _controller.value * 4.0, -1.0),
                          end: Alignment(-1.0 + _controller.value * 4.0, 1.0),
                          colors: const [
                            Colors.transparent,
                            Color(0x40FFFFFF),
                            AppColors.goldLight,
                            Color(0x40FFFFFF),
                            Colors.transparent,
                          ],
                          stops: const [0.0, 0.4, 0.5, 0.6, 1.0],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// -------------------------------------------------------------
// 7. Om Shockwave Effect (Ripple Waves)
// -------------------------------------------------------------
class OmShockwave extends StatefulWidget {
  final Widget child;
  const OmShockwave({super.key, required this.child});

  @override
  State<OmShockwave> createState() => _OmShockwaveState();
}

class _OmShockwaveState extends State<OmShockwave>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final List<Offset> _tapPositions = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _controller.addListener(() {
      if (_controller.isCompleted) {
        _tapPositions.clear();
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (mounted) {
      _tapPositions.add(details.localPosition);
      _controller.forward(from: 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        children: [
          widget.child,
          if (_tapPositions.isNotEmpty)
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _ShockwavePainter(
                    positions: _tapPositions,
                    progress: _controller.value,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ShockwavePainter extends CustomPainter {
  final List<Offset> positions;
  final double progress;

  _ShockwavePainter({required this.positions, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final maxRadius = math.max(size.width, size.height) * 0.6;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    for (final pos in positions) {
      // Multiple concentric shockwave layers
      for (int i = 0; i < 3; i++) {
        final delay = i * 0.15;
        final actualProgress = (progress - delay).clamp(0.0, 1.0);
        if (actualProgress > 0) {
          final radius = actualProgress * maxRadius;
          final opacity = (1.0 - actualProgress) * 0.45;
          paint.color = AppColors.goldLight.withOpacity(opacity);
          canvas.drawCircle(pos, radius, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ShockwavePainter oldDelegate) => true;
}

// -------------------------------------------------------------
// 8. Breathing Temple Image (Continuous Slow Scale Transition)
// -------------------------------------------------------------
class BreathingImage extends StatefulWidget {
  final String? imageUrl;
  const BreathingImage({super.key, this.imageUrl});

  @override
  State<BreathingImage> createState() => _BreathingImageState();
}

class _BreathingImageState extends State<BreathingImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // 8-second inhale, 8-second exhale = 16-second loop
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        // Subtle breathing scale: 1.0 to 1.06
        final scale = 1.0 + (_controller.value * 0.06);
        return Transform.scale(
          scale: scale,
          alignment: Alignment.center,
          child: child,
        );
      },
      child: widget.imageUrl != null
          ? (widget.imageUrl!.startsWith('assets/')
              ? Image.asset(
                  widget.imageUrl!,
                  fit: BoxFit.cover,
                )
              : Image.network(
                  widget.imageUrl!,
                  fit: BoxFit.cover,
                ))
          : Container(
              color: AppColors.darkSurface,
              child: const Center(
                child: Icon(
                  Icons.temple_hindu,
                  size: 80,
                  color: AppColors.gold,
                ),
              ),
            ),
    );
  }
}

// -------------------------------------------------------------
// 9. Sanskrit Text Reveal (Word-by-word reveal glow)
// -------------------------------------------------------------
class SanskritTextReveal extends StatefulWidget {
  final String text;
  final TextStyle style;

  const SanskritTextReveal({
    super.key,
    required this.text,
    required this.style,
  });

  @override
  State<SanskritTextReveal> createState() => _SanskritTextRevealState();
}

class _SanskritTextRevealState extends State<SanskritTextReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<String> _words;

  @override
  void initState() {
    super.initState();
    _words = widget.text.split(RegExp(r'\s+'));
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 350 * _words.length),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Wrap(
          spacing: 6.0,
          runSpacing: 4.0,
          children: List.generate(_words.length, (index) {
            // Normalized range for this specific word
            final double start = index / _words.length;
            final double end = (index + 1) / _words.length;

            final wordProgress =
                ((_controller.value - start) / (end - start)).clamp(0.0, 1.0);

            // Staggered opacity and subtle scale reveal
            final opacity = wordProgress;
            final scale = 0.8 + (wordProgress * 0.2);
            final glow = wordProgress < 1.0 ? wordProgress * 4.0 : 0.0;

            return Transform.scale(
              scale: scale,
              child: Opacity(
                opacity: opacity,
                child: Text(
                  _words[index],
                  style: widget.style.copyWith(
                    shadows: glow > 0
                        ? [
                            Shadow(
                              color: AppColors.goldLight.withOpacity(0.8),
                              blurRadius: glow,
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

// -------------------------------------------------------------
// 10. Gyroscope Fallback Wrapper (Pan / Touch Shift)
// -------------------------------------------------------------
class GyroscopeFallbackWrapper extends StatefulWidget {
  final Widget child;
  const GyroscopeFallbackWrapper({super.key, required this.child});

  @override
  State<GyroscopeFallbackWrapper> createState() =>
      _GyroscopeFallbackWrapperState();
}

class _GyroscopeFallbackWrapperState extends State<GyroscopeFallbackWrapper>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _panX = 0.0;
  double _panY = 0.0;

  @override
  void initState() {
    super.initState();
    // 10-second automatic pan cycle for fallback
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: (e) {
        final screenWidth = MediaQuery.of(context).size.width;
        final screenHeight = MediaQuery.of(context).size.height;
        // Shift up to 10px based on mouse hover position
        setState(() {
          _panX = ((e.position.dx / screenWidth) - 0.5) * 20.0;
          _panY = ((e.position.dy / screenHeight) - 0.5) * 20.0;
        });
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          // Add automatic floating drift when mouse is not active
          final autoDriftX = math.sin(_controller.value * 2 * math.pi) * 6.0;
          final autoDriftY = math.cos(_controller.value * 2 * math.pi) * 6.0;

          return Transform.translate(
            offset: Offset(_panX + autoDriftX, _panY + autoDriftY),
            child: child,
          );
        },
        child: widget.child,
      ),
    );
  }
}
