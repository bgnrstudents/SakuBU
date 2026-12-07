import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/providers/app_providers.dart';
import 'package:sakubu/core/theme/app_theme.dart';
import 'package:sakubu/core/utils/receipt_storage_service.dart';
import 'package:sakubu/features/home/presentation/home_screen.dart';
import 'package:sakubu/features/ledger/presentation/launch_to_input_bottom_sheet.dart';
import 'package:sakubu/features/recap/presentation/recap_screen.dart';
import 'package:sakubu/features/vault/presentation/vault_screen.dart';

class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _selectedIndex = 0;
  bool _didAutoOpenInput = false;
  bool _isHandlingSharedMedia = false;
  StreamSubscription<List<SharedMediaFile>>? _sharedMediaSubscription;
  StreamSubscription<List<Transaction>>? _transactionSubscription;
  Future<void> _backupQueue = Future<void>.value();

  @override
  void initState() {
    super.initState();
    _sharedMediaSubscription = ReceiveSharingIntent.instance
        .getMediaStream()
        .listen(
          (media) => unawaited(_handleSharedMedia(media)),
          onError: (Object error, StackTrace stackTrace) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Gagal menerima gambar: $error')),
              );
            }
          },
        );
    _transactionSubscription = ref
        .read(appDatabaseProvider)
        .select(ref.read(appDatabaseProvider).transactions)
        .watch()
        .listen(
          (_) => _scheduleAutoBackup(),
          onError: (Object error, StackTrace stackTrace) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Gagal memantau transaksi: $error')),
              );
            }
          },
        );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_openInitialInput());
    });
  }

  Future<void> _openInitialInput() async {
    if (!mounted || _didAutoOpenInput) return;
    _didAutoOpenInput = true;
    try {
      final media = await ReceiveSharingIntent.instance.getInitialMedia();
      if (media.any(_isImageMedia)) {
        await _handleSharedMedia(media);
      } else {
        await _openExpenseEntry();
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal membuka gambar: $error')));
      await _openExpenseEntry();
    }
  }

  Future<void> _handleSharedMedia(List<SharedMediaFile> media) async {
    if (!mounted || _isHandlingSharedMedia) return;
    SharedMediaFile? image;
    for (final item in media) {
      if (_isImageMedia(item)) {
        image = item;
        break;
      }
    }
    if (image == null) return;

    _isHandlingSharedMedia = true;
    try {
      final relativePath = await const ReceiptStorageService().compressAndStore(
        image.path,
      );
      if (!mounted) return;
      try {
        await ReceiveSharingIntent.instance.reset();
      } catch (error) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Gambar diterima, tetapi intent tidak direset: $error',
              ),
            ),
          );
        }
      }
      if (!mounted) return;
      setState(() => _selectedIndex = 0);
      await _showExpenseEntry(initialReceiptPath: relativePath);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyiapkan bukti gambar: $error')),
      );
    } finally {
      _isHandlingSharedMedia = false;
    }
  }

  bool _isImageMedia(SharedMediaFile item) =>
      item.type == SharedMediaType.image ||
      item.mimeType?.startsWith('image/') == true;

  void _scheduleAutoBackup() {
    _backupQueue = _backupQueue.then((_) async {
      try {
        await ref.read(backupServiceProvider).exportAndRotate();
      } catch (error) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Backup otomatis gagal: $error')),
          );
        }
      }
    });
  }

  Future<void> _openExpenseEntry() async {
    await _showExpenseEntry();
  }

  Future<void> _showExpenseEntry({String? initialReceiptPath}) async {
    final result = await showModalBottomSheet<ExpenseEntryResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.background,
      showDragHandle: true,
      builder: (_) =>
          LaunchToInputBottomSheet(initialReceiptPath: initialReceiptPath),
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
  void dispose() {
    _sharedMediaSubscription?.cancel();
    _transactionSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onAddExpense: _openExpenseEntry),
      VaultScreen(onAddExpense: _openExpenseEntry),
      RecapScreen(onAddExpense: _openExpenseEntry),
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
