import 'package:flutter/material.dart';
import 'package:sakubu/core/theme/app_theme.dart';

class RecapPlaceholderScreen extends StatelessWidget {
  const RecapPlaceholderScreen({required this.onAddExpense, super.key});

  final VoidCallback onAddExpense;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rekap & Backup'),
        actions: [
          TextButton.icon(
            onPressed: onAddExpense,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Catat'),
          ),
        ],
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.insights_rounded, size: 52, color: AppColors.emerald),
              SizedBox(height: 14),
              Text(
                'Rekap & Backup',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 6),
              Text(
                'Ringkasan dan fitur backup akan hadir di tahap berikutnya.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
