import 'package:flutter/material.dart';
import 'package:goldrush/presentation/providers/habit_provider.dart';
import 'package:goldrush/presentation/widgets/habit_card.dart';
import 'package:provider/provider.dart';
import 'package:goldrush/core/enums.dart';

class HabitScreen extends StatefulWidget {
  const HabitScreen({super.key});

  @override
  State<HabitScreen> createState() => _HabitScreenState();
}

class _HabitScreenState extends State<HabitScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HabitProvider>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Goldrush'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              // Add onboarding or info here
            },
          ),
        ],
      ),
      body: Consumer<HabitProvider>(
        builder: (context, provider, child) {
          if (provider.habits.isEmpty) {
            return _buildEmptyState(context);
          }
          return RefreshIndicator(
            onRefresh: () async => provider.init(),
            child: ListView(
              children: [
                if (provider.buildHabits.isNotEmpty) ...[
                  _buildSectionHeader(context, 'Build Habits'),
                  ...provider.buildHabits.map((habit) => HabitCard(
                    habit: habit,
                    onCheckIn: () => provider.toggleCheckIn(habit.id),
                  )),
                ],
                if (provider.quitHabits.isNotEmpty) ...[
                  _buildSectionHeader(context, 'Quit Habits'),
                  ...provider.quitHabits.map((habit) => HabitCard(
                    habit: habit,
                    onCheckIn: () => provider.toggleCheckIn(habit.id),
                    onRelapse: () => _confirmRelapse(context, habit.id),
                  )),
                ],
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddHabitDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('New Habit'),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.bolt_rounded, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          Text(
            'No habits yet',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.grey),
          ),
          const SizedBox(height: 8),
          const Text('Start your journey by adding your first habit!'),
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

  void _showAddHabitDialog(BuildContext context) {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    HabitType type = HabitType.build;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 24,
                right: 24,
                top: 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Add New Habit', style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 16),
                  SegmentedButton<HabitType>(
                    segments: const [
                      ButtonSegment(value: HabitType.build, label: Text('Build'), icon: Icon(Icons.add)),
                      ButtonSegment(value: HabitType.quit, label: Text('Quit'), icon: Icon(Icons.remove)),
                    ],
                    selected: {type},
                    onSelectionChanged: (newSelection) {
                      setModalState(() {
                        type = newSelection.first;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Habit Name',
                      hintText: 'e.g., Read 15 mins daily',
                    ),
                    autofocus: true,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: descriptionController,
                    decoration: const InputDecoration(labelText: 'Description (optional)'),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      if (nameController.text.isNotEmpty) {
                        context.read<HabitProvider>().addHabit(
                          name: nameController.text,
                          description: descriptionController.text,
                          type: type,
                        );
                        Navigator.pop(context);
                      }
                    },
                    child: const Text('Create'),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          }
        );
      }
    );
  }

  void _confirmRelapse(BuildContext context, String habitId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận tái phạm'),
        content: const Text('Bạn có chắc chắn vừa vi phạm không? Streak của bạn sẽ bị đứt.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
          TextButton(
            onPressed: () {
              context.read<HabitProvider>().reportRelapse(habitId);
              Navigator.pop(context);
            },
            child: const Text('Xác nhận', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
