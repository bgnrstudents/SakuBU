import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sakubu/core/providers/app_providers.dart';
import 'package:sakubu/core/theme/app_theme.dart';
import 'package:sakubu/features/ledger/presentation/launch_to_input_bottom_sheet.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  static final _currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );
  bool _didAutoOpenInput = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_didAutoOpenInput) {
        _didAutoOpenInput = true;
        _openExpenseEntry();
      }
    });
  }

  Future<void> _openExpenseEntry() async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await showModalBottomSheet<ExpenseEntryResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.background,
      showDragHandle: true,
      builder: (_) => const LaunchToInputBottomSheet(),
    );
    if (!mounted || result == null || !result.showUndo) return;

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Tersimpan •'),
          duration: const Duration(seconds: 3),
          action: SnackBarAction(
            label: 'Batalkan',
            onPressed: () async {
              try {
                await ref.read(undoExpenseProvider).call(result.transactionId);
                if (!mounted) return;
                messenger.showSnackBar(
                  const SnackBar(content: Text('Transaksi dibatalkan')),
                );
              } catch (error) {
                if (!mounted) return;
                messenger.showSnackBar(
                  SnackBar(content: Text('Gagal membatalkan: $error')),
                );
              }
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final vault = ref.watch(masterVaultProvider);
    final cycle = ref.watch(activeCycleProvider);
    final wallets = ref.watch(walletsProvider);
    final safeToSpend = ref.watch(safeToSpendTodayProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SakuBU',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          TextButton.icon(
            onPressed: _openExpenseEntry,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Catat'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: vault.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) =>
              _ErrorMessage(message: 'Gagal membaca brankas: $error'),
          data: (masterVault) {
            if (masterVault == null) {
              return const _ErrorMessage(
                message: 'Brankas belum tersedia. Mulai ulang onboarding.',
              );
            }
            return cycle.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) =>
                  _ErrorMessage(message: 'Gagal membaca siklus aktif: $error'),
              data: (activeCycle) {
                if (activeCycle == null) {
                  return const _ErrorMessage(
                    message: 'Siklus anggaran aktif tidak ditemukan.',
                  );
                }
                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                  children: [
                    _DailyLimitCard(
                      safeToSpend: safeToSpend,
                      currency: _currency,
                    ),
                    const SizedBox(height: 14),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Brankas Beasiswa',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.muted,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _currency.format(masterVault.remainingAmount),
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${masterVault.remainingMonths} bulan alokasi tersisa',
                              style: const TextStyle(color: AppColors.muted),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Kantongmu',
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 8),
                    wallets.when(
                      loading: () => const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      error: (error, _) => _ErrorMessage(
                        message: 'Gagal membaca saldo kantong: $error',
                      ),
                      data: (rows) => Column(
                        children: rows.map((wallet) {
                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: _walletColor(wallet.type)
                                    .withValues(alpha: 0.12),
                                child: Icon(
                                  _walletIcon(wallet.type),
                                  color: _walletColor(wallet.type),
                                ),
                              ),
                              title: Text(_walletLabel(wallet.type)),
                              subtitle: wallet.type == 'OPERATIONAL'
                                  ? Text(
                                      '${_currency.format(wallet.currentBalance)} · sisa ${_remainingDays(activeCycle.endDate)} hari',
                                    )
                                  : null,
                              trailing: Text(
                                _currency.format(wallet.currentBalance),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openExpenseEntry,
        backgroundColor: AppColors.emerald,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Catat pengeluaran'),
      ),
    );
  }

  int _remainingDays(DateTime endDate) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final remaining = endDate.difference(today).inDays + 1;
    return remaining < 1 ? 1 : remaining;
  }

  String _walletLabel(String type) => switch (type) {
    'OPERATIONAL' => 'Operasional',
    'SELF_REWARD' => 'Self-Reward',
    'SAVINGS' => 'Tabungan',
    'ACADEMIC' => 'Akademik',
    _ => type,
  };

  IconData _walletIcon(String type) => switch (type) {
    'OPERATIONAL' => Icons.account_balance_wallet_outlined,
    'SELF_REWARD' => Icons.redeem_rounded,
    'SAVINGS' => Icons.savings_outlined,
    'ACADEMIC' => Icons.menu_book_outlined,
    _ => Icons.wallet_outlined,
  };

  Color _walletColor(String type) => switch (type) {
    'OPERATIONAL' => AppColors.emerald,
    'SELF_REWARD' => AppColors.amber,
    'ACADEMIC' => AppColors.coral,
    _ => const Color(0xFF3B82F6),
  };
}

class _DailyLimitCard extends StatelessWidget {
  const _DailyLimitCard({required this.safeToSpend, required this.currency});

  final AsyncValue<int> safeToSpend;
  final NumberFormat currency;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.emerald,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'BATAS AMAN HARI INI',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.7,
              ),
            ),
            const SizedBox(height: 10),
            safeToSpend.when(
              loading: () => const SizedBox(
                height: 34,
                width: 34,
                child: CircularProgressIndicator(color: Colors.white),
              ),
              error: (error, _) => Text(
                'Tidak tersedia: $error',
                style: const TextStyle(color: Colors.white),
              ),
              data: (amount) => Text(
                currency.format(amount),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Gunakan secukupnya, tetap aman sampai akhir siklus.',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorMessage extends StatelessWidget {
  const _ErrorMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(color: AppColors.coral),
      ),
    ),
  );
}
