import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/task_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<TaskModel>('tasksBox');

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'الملف الشخصي',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<TaskModel> box, _) {
          final tasks = box.values.toList();

          final completedTasks = tasks.where((task) => task.isCompleted).length;

          final pendingTasks = tasks.length - completedTasks;

          final completionRate =
              tasks.isEmpty ? 0.0 : (completedTasks / tasks.length) * 100;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(
                      28,
                    ),
                  ),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 55,
                        backgroundImage: AssetImage(
                          'assets/profile.png',
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'محمد',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Task Manager User',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(
                          20,
                        ),
                        child: LinearProgressIndicator(
                          minHeight: 12,
                          value: completionRate / 100,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${completionRate.toStringAsFixed(1)}% معدل الإنجاز',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: _ProfileStatCard(
                        title: 'المهام المنجزة',
                        value: completedTasks.toString(),
                        icon: Icons.check_circle,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _ProfileStatCard(
                        title: 'المهام المتبقية',
                        value: pendingTasks.toString(),
                        icon: Icons.pending_actions,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(
                      28,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'الإنجازات',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _AchievementTile(
                        icon: Icons.workspace_premium,
                        title: 'أول مهمة مكتملة',
                        achieved: completedTasks >= 1,
                      ),
                      _AchievementTile(
                        icon: Icons.local_fire_department,
                        title: 'إنجاز 10 مهام',
                        achieved: completedTasks >= 10,
                      ),
                      _AchievementTile(
                        icon: Icons.emoji_events,
                        title: 'مستخدم محترف',
                        achieved: completedTasks >= 25,
                      ),
                    ],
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

class _ProfileStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _ProfileStatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 32,
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}

class _AchievementTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool achieved;

  const _AchievementTile({
    required this.icon,
    required this.title,
    required this.achieved,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 14,
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: achieved
            ? Colors.green.withOpacity(0.12)
            : Colors.grey.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: achieved ? Colors.green : Colors.grey,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: achieved ? Colors.green : Colors.grey,
              ),
            ),
          ),
          Icon(
            achieved ? Icons.check_circle : Icons.lock_outline,
            color: achieved ? Colors.green : Colors.grey,
          ),
        ],
      ),
    );
  }
}
