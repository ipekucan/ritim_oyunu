import 'package:flutter/material.dart';

class GameStatusBoard extends StatelessWidget {
  final String statusText;
  final String statusEmoji;
  final int score;
  final int highScore;

  const GameStatusBoard({
    super.key,
    required this.statusText,
    required this.statusEmoji,
    required this.score,
    required this.highScore,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Durum mesajı
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                statusEmoji,
                style: const TextStyle(fontSize: 28),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  statusText,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3436),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Skor göstergesi
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _ScoreCard(
                icon: '⭐',
                label: 'Seviye',
                value: score,
                color: const Color(0xFFFFD93D),
              ),
              const SizedBox(width: 16),
              _ScoreCard(
                icon: '🏆',
                label: 'En İyi',
                value: highScore,
                color: const Color(0xFFFF6B6B),
              ),
            ],
          ),
          // Yıldız göstergesi (seviye kadar yıldız)
          if (score > 0) ...[
            const SizedBox(height: 12),
            _StarIndicator(count: score),
          ],
        ],
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  final String icon;
  final String label;
  final int value;
  final Color color;

  const _ScoreCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.2), color.withOpacity(0.1)],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.3), width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: color.withOpacity(0.8),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '$value',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StarIndicator extends StatelessWidget {
  final int count;

  const _StarIndicator({required this.count});

  @override
  Widget build(BuildContext context) {
    final displayCount = count.clamp(0, 10); // Max 10 yıldız göster
    final hasMore = count > 10;

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 2,
      children: [
        for (int i = 0; i < displayCount; i++)
          TweenAnimationBuilder<double>(
            key: ValueKey(i),
            tween: Tween(begin: 0.0, end: 1.0),
            duration: Duration(milliseconds: 200 + (i * 100)),
            curve: Curves.elasticOut,
            builder: (context, value, child) {
              return Transform.scale(
                scale: value,
                child: child,
              );
            },
            child: const Text('⭐', style: TextStyle(fontSize: 18)),
          ),
        if (hasMore)
          Text(
            '+${count - 10}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFFD93D),
            ),
          ),
      ],
    );
  }
}
