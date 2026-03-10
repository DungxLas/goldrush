import 'package:flutter/material.dart';
import 'package:goldrush/core/enums.dart';
import 'package:goldrush/data/models/habit_model.dart';

class HabitCard extends StatelessWidget {
  final HabitModel habit;
  final VoidCallback onCheckIn;
  final VoidCallback? onRelapse;

  const HabitCard({
    super.key,
    required this.habit,
    required this.onCheckIn,
    this.onRelapse,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isCheckedInToday =
        habit.lastCheckIn != null &&
        habit.lastCheckIn!.year == now.year &&
        habit.lastCheckIn!.month == now.month &&
        habit.lastCheckIn!.day == now.day;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      color:
          isCheckedInToday ? Colors.green.withValues(alpha: 0.1) : Colors.white,
      child: InkWell(
        onTap: isCheckedInToday ? null : onCheckIn,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              _buildStreakCounter(context),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      habit.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        decoration:
                            isCheckedInToday
                                ? TextDecoration.lineThrough
                                : null,
                      ),
                    ),
                    if (habit.description != null &&
                        habit.description!.isNotEmpty)
                      Text(
                        habit.description!,
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (habit.type == HabitType.quit && !isCheckedInToday)
                IconButton(
                  icon: const Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.amber,
                  ),
                  onPressed: onRelapse,
                  tooltip: 'Tái phạm',
                ),
              _buildCheckInButton(context, isCheckedInToday),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStreakCounter(BuildContext context) {
    return Column(
      children: [
        Icon(
          Icons.local_fire_department_rounded,
          color: habit.currentStreak > 0 ? Colors.orange : Colors.grey.shade300,
        ),
        Text(
          '${habit.currentStreak}',
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildCheckInButton(BuildContext context, bool isCheckedIn) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCheckedIn ? Colors.green : Colors.transparent,
        border: Border.all(
          color: isCheckedIn ? Colors.green : Colors.grey.shade300,
        ),
      ),
      child: isCheckedIn ? const Icon(Icons.check, color: Colors.white) : null,
    );
  }
}
