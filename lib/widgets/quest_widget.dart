import 'package:flutter/material.dart';

class QuestWidget extends StatelessWidget {
  final bool complete;
  final String title;
  final String rank;
  final VoidCallback onTap;

  const QuestWidget({
    super.key,
    required this.complete,
    required this.rank,
    required this.title,
    required this.onTap,
  });

  Color getRankColor(String rank) {
    switch (rank.toUpperCase()) {
      case 'SSS':
        return const Color(0xFFFFD700);
      case 'S':
        return const Color(0xFFFF6B9D);
      case 'A':
        return const Color(0xFFFFA500);
      case 'B':
        return const Color(0xFF00B4FF);
      case 'C':
        return const Color(0xFF00FF00);
      case 'D':
      case 'E':
      case 'F':
        return const Color(0xFF888888);
      default:
        return const Color(0xFF00B4FF);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rankColor = getRankColor(rank);
    final completionColor = complete ? Colors.green : rankColor;
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF1a1a1a),
              const Color(0xFF2a2a2a),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: completionColor.withValues(alpha: 0.6),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: completionColor.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              // Rank Badge
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      rankColor.withValues(alpha: 0.3),
                      rankColor.withValues(alpha: 0.1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: rankColor, width: 1.5),
                ),
                child: Center(
                  child: Text(
                    rank,
                    style: TextStyle(
                      color: rankColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              // Quest Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: completionColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: completionColor, width: 1),
                          ),
                          child: Text(
                            complete ? '✓ COMPLETED' : '○ AVAILABLE',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: completionColor,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // Arrow
              Icon(
                Icons.chevron_right,
                color: rankColor,
                size: 28,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
