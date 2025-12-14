import 'package:flutter/material.dart';
import 'dart:ui';

class SectionHeadrDelegate extends SliverPersistentHeaderDelegate {
  final String title;
  final String description;

  const SectionHeadrDelegate({required this.title, required this.description});

  // hauteur quand il est déplié
  @override
  double get maxExtent => 320;

  // hauteur minimale quand il est plié (collapsé)
  @override
  double get minExtent => 96;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    // ✅ progress 0..1 (0 = expanded, 1 = collapsed)
    final totalCollapse = maxExtent - minExtent;
    final p = (shrinkOffset / totalCollapse).clamp(0.0, 1.0);

    // ====== Interpolations (tu modifies ici pour changer l’animation) ======
    final bgColor = Color.lerp(Colors.transparent, Colors.deepPurple, p)!;

    final expandedOpacity = 1 - p; // image + gradient + layout bas
    final collapsedOpacity = p; // row compact

    final imageSize = lerpDouble(0, 64, p)!;
    final imageRadius = lerpDouble(0, 12, p)!;

    final titleSize = lerpDouble(32, 18, p)!;
    final descSize = lerpDouble(16, 13, p)!;

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(16),
        bottomRight: Radius.circular(16),
      ),
      child: Container(
        color: bgColor, // ✅ quand p→1, fond devient deepPurple
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ===== Expanded background image (fade out on collapse) =====
            Opacity(
              opacity: expandedOpacity,
              child: Image.asset('images/chapter1.jpg', fit: BoxFit.cover),
            ),

            // ===== Expanded gradient overlay (fade out) =====
            Opacity(
              opacity: expandedOpacity,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.white.withOpacity(0.95),
                    ],
                  ),
                ),
              ),
            ),
            // ===== Back button (top-left) =====
            Opacity(
              opacity: expandedOpacity,
              child: Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  color: Colors.white,
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            // ===== Expanded layout (bottom-left) =====
            Align(
              alignment: Alignment.bottomLeft,
              child: Opacity(
                opacity: expandedOpacity,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ===== Collapsed layout (row: square image left + texts right) =====
            Align(
              alignment: Alignment.centerLeft,
              child: Opacity(
                opacity: collapsedOpacity,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        color: Colors.white,
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(imageRadius),
                        child: SizedBox(
                          width: imageSize,
                          height: imageSize,
                          child: Image.asset(
                            'images/chapter1.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: titleSize,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              description,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: descSize,
                                color: Colors.white.withOpacity(0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // optimisation: rebuild seulement si data change
  @override
  bool shouldRebuild(covariant SectionHeadrDelegate oldDelegate) {
    return oldDelegate.title != title || oldDelegate.description != description;
  }
}
