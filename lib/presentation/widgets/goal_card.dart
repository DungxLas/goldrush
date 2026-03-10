import 'package:flutter/material.dart';
import 'package:goldrush/data/models/goal_model.dart';
import 'package:intl/intl.dart';

class GoalCard extends StatelessWidget {
  final GoalModel goal;
  final Function(double) onProgressChanged;
  final VoidCallback onDelete;

  const GoalCard({
    super.key,
    required this.goal,
    required this.onProgressChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final daysRemaining = goal.deadline.difference(DateTime.now()).inDays;
    final progressPercentage = (goal.progress * 100).toInt();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    goal.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'delete') onDelete();
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(value: 'delete', child: Text('Delete', style: TextStyle(color: Colors.red))),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              daysRemaining >= 0 
                  ? 'Còn $daysRemaining ngày • Deadline: ${DateFormat('dd/MM/yyyy').format(goal.deadline)}'
                  : 'Quá hạn ${daysRemaining.abs()} ngày',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: daysRemaining >= 0 ? Colors.grey : Colors.red,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('$progressPercentage%', style: Theme.of(context).textTheme.labelLarge),
                Text('Tiến độ', style: Theme.of(context).textTheme.labelSmall),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: goal.progress,
                minHeight: 8,
                backgroundColor: Colors.grey.shade100,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Theme.of(context).primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Slider(
              value: goal.progress,
              onChanged: onProgressChanged,
              divisions: 20,
              label: '$progressPercentage%',
            ),
          ],
        ),
      ),
    );
  }
}
