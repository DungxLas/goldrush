import 'package:flutter/material.dart';
import 'package:goldrush/presentation/providers/goal_provider.dart';
import 'package:goldrush/presentation/widgets/goal_card.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class GoalScreen extends StatefulWidget {
  const GoalScreen({super.key});

  @override
  State<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends State<GoalScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GoalProvider>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mục tiêu'),
      ),
      body: Consumer<GoalProvider>(
        builder: (context, provider, child) {
          if (provider.goals.isEmpty) {
            return _buildEmptyState(context);
          }
          return ListView(
            children: [
              if (provider.activeGoals.isNotEmpty) ...[
                _buildSectionHeader(context, 'Đang thực hiện'),
                ...provider.activeGoals.map((goal) => GoalCard(
                  goal: goal,
                  onProgressChanged: (val) => provider.updateProgress(goal.id, val),
                  onDelete: () => provider.deleteGoal(goal.id),
                )),
              ],
              if (provider.completedGoals.isNotEmpty) ...[
                const SizedBox(height: 24),
                _buildSectionHeader(context, 'Đã hoàn thành'),
                ...provider.completedGoals.map((goal) => GoalCard(
                  goal: goal,
                  onProgressChanged: (val) => provider.updateProgress(goal.id, val),
                  onDelete: () => provider.deleteGoal(goal.id),
                )),
              ],
              const SizedBox(height: 80),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddGoalDialog(context),
        label: const Text('Mục tiêu mới'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.flag_outlined, size: 64, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(
            'Chưa có mục tiêu nào',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.grey),
          ),
          const SizedBox(height: 8),
          const Text('Hãy đặt ra mục tiêu lớn lao đầu tiên nhé!'),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          letterSpacing: 1.2,
          color: Colors.grey,
        ),
      ),
    );
  }

  void _showAddGoalDialog(BuildContext context) {
    final nameController = TextEditingController();
    final descController = TextEditingController();
    DateTime selectedDate = DateTime.now().add(const Duration(days: 30));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 24, right: 24, top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Đặt mục tiêu mới', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 16),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Tên mục tiêu', hintText: 'VD: Mua Macbook Pro 2026'),
                autofocus: true,
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Hạn chót (Deadline)'),
                subtitle: Text(DateFormat('dd/MM/yyyy').format(selectedDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: selectedDate,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 3650)),
                  );
                  if (picked != null) {
                    setModalState(() => selectedDate = picked);
                  }
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (nameController.text.isNotEmpty) {
                    context.read<GoalProvider>().addGoal(
                      name: nameController.text,
                      description: descController.text,
                      deadline: selectedDate,
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text('Xác nhận'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
