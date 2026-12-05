import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/providers/app_providers.dart';
import 'package:sakubu/core/theme/app_theme.dart';
import 'package:sakubu/core/utils/currency_format.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({required this.onAddExpense, super.key});

  final VoidCallback onAddExpense;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(appStatsProvider);
    final cycle = ref.watch(activeCycleProvider);
    final wallets = ref.watch(walletsProvider);
    final todayLog = ref.watch(todayDailyLogProvider);
    final safeToSpend = ref.watch(safeToSpendTodayProvider);
    final transactions = ref.watch(recentTransactionsProvider);
    final hideBalances = ref.watch(privacyModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SakuBU',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          stats.when(
            loading: () => const _StatPill(icon: '🔥', value: '…'),
            error: (error, _) => const _StatPill(icon: '🔥', value: '!'),
            data: (value) =>
                _StatPill(icon: '🔥', value: '${value?.currentStreak ?? 0}'),
          ),
          const SizedBox(width: 4),
          cycle.when(
            loading: () => const _StatPill(icon: '🛡️', value: '…/1'),
            error: (error, _) => const _StatPill(icon: '🛡️', value: '!'),
            data: (value) => _StatPill(
              icon: '🛡️',
              value: '${value?.streakFreezeAvailable ?? 0}/1',
            ),
          ),
          const SizedBox(width: 2),
          TextButton.icon(
            onPressed: onAddExpense,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Catat'),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(safeToSpendTodayProvider);
            await ref.read(walletsProvider.future);
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
            children: [
              _buildMoodCard(
                context,
                safeToSpend: safeToSpend,
                todayLog: todayLog,
              ),
              const SizedBox(height: 12),
              _buildStatsRow(
                wallets: wallets,
                cycle: cycle,
                hideBalances: hideBalances,
              ),
              _buildNoSpendButton(ref, context, todayLog),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Transaksi terbaru',
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  TextButton(
                    onPressed: onAddExpense,
                    child: const Text('Lihat semua'),
                  ),
                ],
              ),
              transactions.when(
                loading: () => const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (error, _) =>
                    _InlineError(message: 'Gagal memuat transaksi: $error'),
                data: (items) => items.isEmpty
                    ? const _EmptyTransactions()
                    : Column(
                        children: items
                            .map(
                              (item) => _TransactionTile(
                                item: item,
                                onOpenReceipt:
                                    item.transaction.receiptPath == null
                                    ? null
                                    : () => _showReceipt(
                                        context,
                                        item.transaction.receiptPath!,
                                      ),
                              ),
                            )
                            .toList(),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoodCard(
    BuildContext context, {
    required AsyncValue<int> safeToSpend,
    required AsyncValue<DailyLog?> todayLog,
  }) {
    return safeToSpend.when(
      loading: () => const _LoadingCard(),
      error: (error, _) =>
          _InlineError(message: 'Batas aman belum tersedia: $error'),
      data: (limit) => todayLog.when(
        loading: () => const _LoadingCard(),
        error: (error, _) =>
            _InlineError(message: 'Log hari ini gagal: $error'),
        data: (log) {
          final spent = log?.totalOperationalSpent ?? 0;
          final ratio = limit <= 0 ? 0.0 : (limit - spent) / limit;
          final mood = _moodFor(ratio);
          final spentRatio = limit <= 0
              ? (spent > 0 ? 1.0 : 0.0)
              : (spent / limit).clamp(0.0, 1.0);
          return Card(
            color: mood.color,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      mood.label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'BATAS AMAN HARI INI',
                    style: TextStyle(
                      color: Colors.white,
                      letterSpacing: 0.7,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    CurrencyFormat.rupiah.format(limit),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 18),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: LinearProgressIndicator(
                      value: spentRatio,
                      minHeight: 9,
                      backgroundColor: Colors.white.withValues(alpha: 0.28),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    'Terpakai ${CurrencyFormat.rupiah.format(spent)} hari ini',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatsRow({
    required AsyncValue<List<Wallet>> wallets,
    required AsyncValue<MonthlyCycle?> cycle,
    required bool hideBalances,
  }) {
    return Row(
      children: [
        Expanded(
          child: wallets.when(
            loading: () => const _StatCard(
              label: 'Sisa operasional',
              value: 'Memuat…',
              icon: Icons.account_balance_wallet_outlined,
            ),
            error: (error, _) => const _StatCard(
              label: 'Sisa operasional',
              value: '—',
              icon: Icons.account_balance_wallet_outlined,
            ),
            data: (items) {
              final operational = items
                  .where((wallet) => wallet.type == 'OPERATIONAL')
                  .firstOrNull;
              return _StatCard(
                label: 'Sisa operasional',
                value: hideBalances
                    ? 'Rp ••••••'
                    : CurrencyFormat.rupiah.format(
                        operational?.currentBalance ?? 0,
                      ),
                icon: Icons.account_balance_wallet_outlined,
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: cycle.when(
            loading: () => const _StatCard(
              label: 'Hitung mundur',
              value: 'Memuat…',
              icon: Icons.calendar_month_outlined,
            ),
            error: (error, _) => const _StatCard(
              label: 'Hitung mundur',
              value: '—',
              icon: Icons.calendar_month_outlined,
            ),
            data: (activeCycle) => _StatCard(
              label: 'Hitung mundur',
              value: '${_remainingDays(activeCycle?.endDate)} hari lagi',
              icon: Icons.calendar_month_outlined,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNoSpendButton(
    WidgetRef ref,
    BuildContext context,
    AsyncValue<DailyLog?> todayLog,
  ) {
    final canCheckIn = todayLog.when(
      loading: () => false,
      error: (error, _) => false,
      data: (log) =>
          (log?.totalOperationalSpent ?? 0) == 0 && log?.status != 'NO_SPEND',
    );
    if (!canCheckIn) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: SizedBox(
        width: double.infinity,
        child: FilledButton.icon(
          onPressed: () async {
            try {
              await ref.read(markNoSpendTodayProvider).call();
              if (!context.mounted) return;
              await showDialog<void>(
                context: context,
                builder: (context) => const _CheckInCelebration(),
              );
            } catch (error) {
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Check-in belum tersimpan: $error')),
              );
            }
          },
          icon: const Text('✨'),
          label: const Text('Nol Jajan Hari Ini (+1 Streak)'),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.amber,
            foregroundColor: AppColors.ink,
          ),
        ),
      ),
    );
  }

  Future<void> _showReceipt(BuildContext context, String path) =>
      showDialog<void>(
        context: context,
        builder: (context) => Dialog(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ),
                Flexible(
                  child: Image.file(
                    File(path),
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('Bukti tidak dapat dibuka.'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  _Mood _moodFor(double ratio) {
    if (ratio > 0.60) {
      return const _Mood('Sultan Santai', AppColors.emerald);
    }
    if (ratio >= 0.20) return const _Mood('Aman Terkendali', Color(0xFF0EA5E9));
    if (ratio > 0) return const _Mood('Waspada Akhir Bulan', AppColors.amber);
    return const _Mood('Darurat Mie Instan', AppColors.coral);
  }

  int _remainingDays(DateTime? endDate) {
    if (endDate == null) return 0;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final days = endDate.difference(today).inDays + 1;
    return days < 1 ? 1 : days;
  }
}

class _Mood {
  const _Mood(this.label, this.color);

  final String label;
  final Color color;
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.icon, required this.value});

  final String icon;
  final String value;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.symmetric(vertical: 9, horizontal: 3),
    padding: const EdgeInsets.symmetric(horizontal: 9),
    decoration: BoxDecoration(
      color: const Color(0xFFE2E8F0),
      borderRadius: BorderRadius.circular(18),
    ),
    child: Center(
      child: Text(
        '$icon $value',
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
      ),
    ),
  );
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) => const Card(
    child: SizedBox(
      height: 190,
      child: Center(child: CircularProgressIndicator()),
    ),
  );
}

class _InlineError extends StatelessWidget {
  const _InlineError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Text(message, style: const TextStyle(color: AppColors.coral)),
    ),
  );
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 19, color: AppColors.emerald),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: AppColors.muted),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    ),
  );
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.item, required this.onOpenReceipt});

  final RecentTransaction item;
  final VoidCallback? onOpenReceipt;

  @override
  Widget build(BuildContext context) {
    final transaction = item.transaction;
    final isExpense = transaction.type == 'EXPENSE';
    final verified = transaction.verificationStatus == 'VERIFIED';
    final walletLabel = switch (item.wallet.type) {
      'OPERATIONAL' => 'Operasional',
      'SELF_REWARD' => 'Self-Reward',
      'SAVINGS' => 'Tabungan',
      'ACADEMIC' => 'Akademik',
      _ => item.wallet.type,
    };
    return Card(
      child: ListTile(
        onTap: onOpenReceipt,
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE2E8F0),
          child: Icon(_categoryIcon(transaction.categoryTag)),
        ),
        title: Text(
          transaction.categoryTag,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              _SmallBadge(label: walletLabel, color: AppColors.muted),
              _SmallBadge(
                label: verified ? '✓ Bukti SS' : '! Tanpa Bukti',
                color: verified ? AppColors.emerald : AppColors.amber,
              ),
            ],
          ),
        ),
        trailing: Text(
          '${isExpense ? '−' : '+'}${CurrencyFormat.rupiah.format(transaction.amount)}',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: isExpense ? AppColors.ink : AppColors.emerald,
          ),
        ),
      ),
    );
  }

  IconData _categoryIcon(String category) {
    if (category.toLowerCase().contains('makan')) return Icons.restaurant;
    if (category.toLowerCase().contains('kopi')) return Icons.coffee;
    if (category.toLowerCase().contains('print') ||
        category.toLowerCase().contains('buku')) {
      return Icons.menu_book;
    }
    if (category.toLowerCase().contains('transport') ||
        category.toLowerCase().contains('bensin')) {
      return Icons.directions_bus;
    }
    if (category.toLowerCase().contains('drip') ||
        category.toLowerCase().contains('alokasi')) {
      return Icons.savings;
    }
    return Icons.receipt_long;
  }
}

class _SmallBadge extends StatelessWidget {
  const _SmallBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.11),
      borderRadius: BorderRadius.circular(9),
    ),
    child: Text(
      label,
      style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w700),
    ),
  );
}

class _EmptyTransactions extends StatelessWidget {
  const _EmptyTransactions();

  @override
  Widget build(BuildContext context) => const Card(
    child: Padding(
      padding: EdgeInsets.all(22),
      child: Center(
        child: Text(
          'Belum ada transaksi. Catat pengeluaran pertamamu.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.muted),
        ),
      ),
    ),
  );
}

class _CheckInCelebration extends StatelessWidget {
  const _CheckInCelebration();

  @override
  Widget build(BuildContext context) => Dialog(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.celebration_rounded,
            size: 60,
            color: AppColors.amber,
          ),
          const SizedBox(height: 12),
          Text(
            'Keren! Satu hari lebih hemat 🔥',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const Text(
            'Check-in berhasil. Streak-mu bertambah.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Mantap!'),
          ),
        ],
      ),
    ),
  );
}
