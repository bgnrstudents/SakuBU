import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/providers/app_providers.dart';
import 'package:sakubu/core/theme/app_theme.dart';
import 'package:sakubu/core/utils/currency_format.dart';

const _academicTags = [
  'Semua',
  'Buku/Modul',
  'Print/ATK',
  'Kuota/Internet',
  'Tools/Lisensi',
];

class VaultScreen extends ConsumerStatefulWidget {
  const VaultScreen({required this.onAddExpense, super.key});

  final VoidCallback onAddExpense;

  @override
  ConsumerState<VaultScreen> createState() => _VaultScreenState();
}

class _VaultScreenState extends ConsumerState<VaultScreen> {
  String _selectedAcademicTag = 'Semua';
  bool _busy = false;

  Future<void> _stretchCycle(int days) async {
    try {
      final endDate = await ref.read(stretchActiveCycleProvider).call(days);
      if (!mounted) return;
      final formatted = DateFormat('d MMMM y', 'id_ID').format(endDate);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Siklus diperpanjang sampai $formatted')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memperpanjang siklus: $error')),
      );
    }
  }

  Future<void> _showStretchChoices() async {
    final selectedDays = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Perpanjang durasi siklus',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              const Text(
                'Batas aman harian akan dihitung ulang otomatis.',
                style: TextStyle(color: AppColors.muted),
              ),
              const SizedBox(height: 18),
              Row(
                children: [7, 14, 30].map((days) {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context, days),
                        child: Text('+$days hari'),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
    if (selectedDays != null) await _stretchCycle(selectedDays);
  }

  Future<void> _confirmMonthlyDrip() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cairkan jatah bulan berikutnya?'),
        content: const Text(
          'Siklus aktif akan ditutup, sisa operasional dipindahkan ke tabungan, '
          'lalu jatah berikutnya dibagi ke kantong.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Nanti'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Cairkan jatah'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _runVaultAction(
      () => ref.read(executeMonthlyDripProvider).call(),
      successMessage: 'Jatah bulan berikutnya berhasil dicairkan.',
    );
  }

  Future<void> _showBorrowDialog(int savingsBalance) async {
    final controller = TextEditingController();
    String? error;
    final amount = await showDialog<int>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Pinjam dari Tabungan'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Saldo tersedia: ${CurrencyFormat.rupiah.format(savingsBalance)}',
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                autofocus: true,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: 'Nominal pinjaman',
                  errorText: error,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                final value = int.tryParse(controller.text);
                if (value == null || value <= 0) {
                  setDialogState(
                    () => error = 'Masukkan nominal lebih dari Rp0.',
                  );
                  return;
                }
                if (value > savingsBalance) {
                  setDialogState(
                    () => error = 'Maksimal sebesar saldo tabungan.',
                  );
                  return;
                }
                Navigator.pop(dialogContext, value);
              },
              child: const Text('Pinjam'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (amount == null) return;
    await _runVaultAction(
      () => ref.read(borrowFromSavingsProvider).call(amount),
      successMessage:
          'Pinjaman tercatat dan akan dilunasi pada siklus berikutnya.',
    );
  }

  Future<void> _runVaultAction(
    Future<Object?> Function() action, {
    required String successMessage,
  }) async {
    setState(() => _busy = true);
    try {
      await action();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(successMessage)));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Tindakan gagal: $error')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final masterVault = ref.watch(masterVaultProvider);
    final activeCycle = ref.watch(activeCycleProvider);
    final wallets = ref.watch(walletsProvider);
    final debts = ref.watch(unpaidDebtsProvider);
    final transactions = ref.watch(recentTransactionsProvider);
    final balancesVisible = ref.watch(privacyModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Brankas & Kantong',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          TextButton.icon(
            onPressed: widget.onAddExpense,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Catat'),
          ),
          IconButton(
            tooltip: balancesVisible ? 'Sembunyikan saldo' : 'Tampilkan saldo',
            onPressed: () => ref.read(privacyModeProvider.notifier).toggle(),
            icon: Icon(
              balancesVisible ? Icons.visibility : Icons.visibility_off,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(masterVaultProvider);
            ref.invalidate(activeCycleProvider);
            ref.invalidate(walletsProvider);
            await ref.read(masterVaultProvider.future);
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
            children: [
              masterVault.when(
                loading: () => const _LoadingVaultCard(),
                error: (error, _) =>
                    _ErrorCard(message: 'Gagal memuat brankas: $error'),
                data: (vault) => activeCycle.when(
                  loading: () => const _LoadingVaultCard(),
                  error: (error, _) =>
                      _ErrorCard(message: 'Siklus gagal dimuat: $error'),
                  data: (cycle) => _MasterVaultCard(
                    vault: vault,
                    cycle: cycle,
                    visible: balancesVisible,
                    busy: _busy,
                    onStretch: _showStretchChoices,
                    onManualDrip: _confirmMonthlyDrip,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              debts.when(
                loading: () => const SizedBox.shrink(),
                error: (error, _) =>
                    _ErrorCard(message: 'Gagal memuat pinjaman: $error'),
                data: (unpaid) => unpaid.isEmpty
                    ? const SizedBox.shrink()
                    : _DebtBanner(debts: unpaid),
              ),
              const SizedBox(height: 10),
              wallets.when(
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: CircularProgressIndicator(),
                  ),
                ),
                error: (error, _) =>
                    _ErrorCard(message: 'Gagal memuat kantong: $error'),
                data: (items) => Column(
                  children: [
                    for (final type in [
                      'OPERATIONAL',
                      'SELF_REWARD',
                      'SAVINGS',
                      'ACADEMIC',
                    ])
                      if (items.any((wallet) => wallet.type == type))
                        _WalletCard(
                          wallet: items.firstWhere(
                            (wallet) => wallet.type == type,
                          ),
                          visible: balancesVisible,
                          onBorrow: type == 'SAVINGS'
                              ? () => _showBorrowDialog(
                                  items
                                      .firstWhere(
                                        (wallet) => wallet.type == type,
                                      )
                                      .currentBalance,
                                )
                              : null,
                          academicFilter: type == 'ACADEMIC'
                              ? _selectedAcademicTag
                              : null,
                          onAcademicFilterChanged: type == 'ACADEMIC'
                              ? (tag) =>
                                    setState(() => _selectedAcademicTag = tag)
                              : null,
                          academicTransactions: type == 'ACADEMIC'
                              ? transactions
                              : null,
                        ),
                  ],
                ),
              ),
              if (_busy)
                const Padding(
                  padding: EdgeInsets.all(14),
                  child: Center(child: CircularProgressIndicator()),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MasterVaultCard extends StatelessWidget {
  const _MasterVaultCard({
    required this.vault,
    required this.cycle,
    required this.visible,
    required this.busy,
    required this.onStretch,
    required this.onManualDrip,
  });

  final MasterVault? vault;
  final MonthlyCycle? cycle;
  final bool visible;
  final bool busy;
  final VoidCallback onStretch;
  final VoidCallback onManualDrip;

  @override
  Widget build(BuildContext context) {
    final endDate = cycle?.endDate;
    final dateText = endDate == null
        ? 'Belum ada siklus aktif'
        : 'Perkiraan pencairan berikutnya: ${DateFormat('d MMM y', 'id_ID').format(endDate)}';

    return Card(
      color: const Color(0xFF0F172A),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.lock_outline_rounded, color: Colors.white),
                SizedBox(width: 8),
                Text(
                  'Brankas Induk',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              visible
                  ? CurrencyFormat.rupiah.format(vault?.remainingAmount ?? 0)
                  : 'Rp ••••••',
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(color: Colors.white, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 3),
            Text(
              '${vault?.remainingMonths ?? 0} jatah bulan tersisa',
              style: const TextStyle(color: Color(0xFFCBD5E1)),
            ),
            const SizedBox(height: 5),
            Text(dateText, style: const TextStyle(color: Color(0xFFCBD5E1))),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: busy || cycle == null ? null : onStretch,
              icon: const Icon(Icons.calendar_month_outlined),
              label: const Text('Perpanjang Durasi (+Hari)'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white54),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: busy || vault == null || vault!.remainingMonths <= 0
                  ? null
                  : onManualDrip,
              icon: const Icon(Icons.payments_outlined),
              label: const Text('Cairkan Jatah Bulan Berikutnya'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(46),
                backgroundColor: AppColors.emerald,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WalletCard extends StatelessWidget {
  const _WalletCard({
    required this.wallet,
    required this.visible,
    required this.onBorrow,
    required this.academicFilter,
    required this.onAcademicFilterChanged,
    required this.academicTransactions,
  });

  final Wallet wallet;
  final bool visible;
  final VoidCallback? onBorrow;
  final String? academicFilter;
  final ValueChanged<String>? onAcademicFilterChanged;
  final AsyncValue<List<RecentTransaction>>? academicTransactions;

  @override
  Widget build(BuildContext context) {
    final isAcademic = wallet.type == 'ACADEMIC';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    _walletName(wallet.type),
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  visible
                      ? CurrencyFormat.rupiah.format(wallet.currentBalance)
                      : 'Rp ••••••',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            if (onBorrow != null) ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: wallet.currentBalance > 0 ? onBorrow : null,
                icon: const Icon(Icons.swap_horiz_rounded),
                label: const Text('Pinjam dari Tabungan'),
              ),
            ],
            if (isAcademic) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: _academicTags.map((tag) {
                  return ChoiceChip(
                    label: Text(tag),
                    selected: academicFilter == tag,
                    onSelected: (_) => onAcademicFilterChanged?.call(tag),
                    visualDensity: VisualDensity.compact,
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              academicTransactions?.when(
                    loading: () => const LinearProgressIndicator(),
                    error: (error, _) => Text(
                      'Filter transaksi gagal: $error',
                      style: const TextStyle(color: AppColors.coral),
                    ),
                    data: (transactions) {
                      final academic = transactions.where(
                        (item) => item.wallet.type == 'ACADEMIC',
                      );
                      final filtered = academic
                          .where(
                            (item) =>
                                academicFilter == 'Semua' ||
                                item.transaction.categoryTag == academicFilter,
                          )
                          .toList();
                      if (filtered.isEmpty) {
                        return const Text(
                          'Belum ada transaksi untuk filter ini.',
                          style: TextStyle(color: AppColors.muted),
                        );
                      }
                      return Column(
                        children: filtered.take(3).map((item) {
                          return ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text(item.transaction.categoryTag),
                            subtitle: Text(
                              DateFormat(
                                'd MMM, HH:mm',
                                'id_ID',
                              ).format(item.transaction.createdAt),
                            ),
                            trailing: Text(
                              '${item.transaction.type == 'EXPENSE' ? '−' : '+'}${CurrencyFormat.rupiah.format(item.transaction.amount)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ) ??
                  const SizedBox.shrink(),
            ],
          ],
        ),
      ),
    );
  }

  String _walletName(String type) => switch (type) {
    'OPERATIONAL' => 'Operasional',
    'SELF_REWARD' => 'Self-Reward',
    'SAVINGS' => 'Tabungan',
    'ACADEMIC' => 'Akademik',
    _ => type,
  };
}

class _DebtBanner extends StatelessWidget {
  const _DebtBanner({required this.debts});

  final List<InternalDebt> debts;

  @override
  Widget build(BuildContext context) {
    final total = debts.fold<int>(0, (sum, debt) => sum + debt.amount);
    return Card(
      color: AppColors.amber.withValues(alpha: 0.14),
      child: ListTile(
        leading: const Icon(Icons.info_outline, color: AppColors.amber),
        title: const Text(
          'Ada pinjaman tabungan yang belum lunas',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          '${debts.length} pinjaman · ${CurrencyFormat.rupiah.format(total)} akan dipotong dari jatah berikutnya.',
        ),
      ),
    );
  }
}

class _LoadingVaultCard extends StatelessWidget {
  const _LoadingVaultCard();

  @override
  Widget build(BuildContext context) => const Card(
    child: SizedBox(
      height: 190,
      child: Center(child: CircularProgressIndicator()),
    ),
  );
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Text(message, style: const TextStyle(color: AppColors.coral)),
    ),
  );
}
