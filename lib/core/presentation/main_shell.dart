import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sakubu/core/providers/app_providers.dart';
import 'package:sakubu/core/theme/app_theme.dart';
import 'package:sakubu/features/home/presentation/home_screen.dart';
import 'package:sakubu/features/ledger/presentation/launch_to_input_bottom_sheet.dart';
import 'package:sakubu/features/recap/presentation/recap_placeholder_screen.dart';
import 'package:sakubu/features/vault/presentation/vault_screen.dart';

class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _selectedIndex = 0;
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
    final result = await showModalBottomSheet<ExpenseEntryResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.background,
      showDragHandle: true,
      builder: (_) => const LaunchToInputBottomSheet(),
    );
    if (!mounted || result == null || !result.showUndo) return;

    final messenger = ScaffoldMessenger.of(context);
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
    final pages = [
      HomeScreen(onAddExpense: _openExpenseEntry),
      VaultScreen(onAddExpense: _openExpenseEntry),
      RecapPlaceholderScreen(onAddExpense: _openExpenseEntry),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.emerald,
        unselectedItemColor: AppColors.muted,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet_outlined),
            activeIcon: Icon(Icons.account_balance_wallet_rounded),
            label: 'Brankas & Kantong',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insights_outlined),
            activeIcon: Icon(Icons.insights_rounded),
            label: 'Rekap & Backup',
          ),
        ],
      ),
    );
  }
}
