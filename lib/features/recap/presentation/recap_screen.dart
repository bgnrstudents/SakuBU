import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show OrderingTerm, innerJoin;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart' show PdfColors;
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:sakubu/core/database/database_values.dart';
import 'package:sakubu/core/providers/app_providers.dart';
import 'package:sakubu/core/theme/app_theme.dart';
import 'package:sakubu/core/utils/receipt_storage_service.dart';
import 'package:sakubu/features/recap/presentation/recap_providers.dart';
import 'package:share_plus/share_plus.dart';

class RecapScreen extends ConsumerStatefulWidget {
  const RecapScreen({required this.onAddExpense, super.key});

  final VoidCallback onAddExpense;

  @override
  ConsumerState<RecapScreen> createState() => _RecapScreenState();
}

class _RecapScreenState extends ConsumerState<RecapScreen> {
  final _recapCardKey = GlobalKey();
  bool _isBusy = false;

  static final _currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );

  Future<void> _shareRecap(RecapSummary summary) async {
    final renderObject = _recapCardKey.currentContext?.findRenderObject();
    if (renderObject is! RenderRepaintBoundary) {
      throw StateError('Kartu rekap belum siap untuk dibagikan.');
    }

    final image = await renderObject.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    if (data == null) throw StateError('Gagal membuat gambar kartu rekap.');

    final temporaryDirectory = await getTemporaryDirectory();
    final file = File(p.join(temporaryDirectory.path, 'sakubu_rekap.png'));
    await file.writeAsBytes(data.buffer.asUint8List(), flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        text: 'Rekap SakuBU • streak ${summary.longestStreak} hari',
      ),
    );
  }

  Future<void> _exportAcademicReport() async {
    final database = ref.read(appDatabaseProvider);
    final query =
        database.select(database.transactions).join([
            innerJoin(
              database.wallets,
              database.wallets.id.equalsExp(database.transactions.walletId),
            ),
          ])
          ..where(database.wallets.type.equals(WalletType.academic))
          ..where(database.transactions.type.equals(TransactionType.expense))
          ..orderBy([OrderingTerm.desc(database.transactions.createdAt)]);
    final rows = await query.get();
    final pdf = pw.Document();
    final entries = <pw.Widget>[
      pw.Header(
        level: 0,
        child: pw.Text('Laporan Pengeluaran Akademik SakuBU'),
      ),
      pw.Text(
        'Dibuat ${DateFormat('d MMMM y', 'id_ID').format(DateTime.now())}',
      ),
      pw.SizedBox(height: 16),
    ];

    for (final row in rows) {
      final transaction = row.readTable(database.transactions);
      final receiptPath = transaction.receiptPath;
      Uint8List? thumbnail;
      if (transaction.verificationStatus == 'VERIFIED' && receiptPath == null) {
        throw StateError(
          'Path bukti transaksi ${transaction.id} tidak tersedia.',
        );
      }
      if (transaction.verificationStatus == 'VERIFIED') {
        final verifiedReceiptPath = receiptPath!;
        final receiptFile = await const ReceiptStorageService().resolve(
          verifiedReceiptPath,
        );
        if (!await receiptFile.exists()) {
          throw StateError('File bukti tidak ditemukan: $verifiedReceiptPath');
        }
        thumbnail = await FlutterImageCompress.compressWithFile(
          receiptFile.path,
          minWidth: 800,
          minHeight: 800,
          quality: 70,
          format: CompressFormat.jpeg,
        );
        if (thumbnail == null) {
          throw StateError(
            'Gagal membaca bukti untuk transaksi ${transaction.id}.',
          );
        }
      }

      final itemChildren = <pw.Widget>[
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                '${transaction.categoryTag} • ${_currency.format(transaction.amount)}',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
              pw.Text(
                DateFormat(
                  'd MMM y, HH:mm',
                  'id_ID',
                ).format(transaction.createdAt),
              ),
              if (transaction.note?.isNotEmpty == true)
                pw.Text(transaction.note!),
              if (transaction.verificationStatus != 'VERIFIED')
                pw.Text(
                  '[Tanpa Bukti]',
                  style: pw.TextStyle(color: PdfColors.orange),
                ),
            ],
          ),
        ),
      ];
      if (thumbnail != null) {
        itemChildren.add(
          pw.SizedBox(
            width: 72,
            height: 72,
            child: pw.Image(pw.MemoryImage(thumbnail), fit: pw.BoxFit.contain),
          ),
        );
      }

      entries.add(
        pw.Container(
          padding: const pw.EdgeInsets.symmetric(vertical: 10),
          decoration: const pw.BoxDecoration(
            border: pw.Border(bottom: pw.BorderSide()),
          ),
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: itemChildren,
          ),
        ),
      );
    }

    pdf.addPage(pw.MultiPage(build: (_) => entries));
    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: 'laporan_akademik_sakubu.pdf',
    );
  }

  Future<void> _sendBackup() async {
    final file = await ref.read(backupServiceProvider).exportAndRotate();
    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path)], text: 'Backup data SakuBU'),
    );
  }

  Future<void> _restoreBackup() async {
    final selection = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: const ['json'],
    );
    if (selection == null) return;
    final selectedPath = selection.path;
    if (selectedPath == null) {
      throw StateError('File backup tidak dapat dibaca dari penyimpanan.');
    }

    final file = File(selectedPath);
    final backupService = ref.read(backupServiceProvider);
    await backupService.validate(file);
    if (!mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pulihkan backup?'),
        content: const Text(
          'Data lokal saat ini akan diganti dengan isi file backup.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Pulihkan'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await backupService.restore(file);
  }

  Future<void> _runAction(
    Future<void> Function() action, {
    required String successMessage,
  }) async {
    if (_isBusy) return;
    setState(() => _isBusy = true);
    try {
      await action();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(successMessage)));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Gagal: $error')));
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final recap = ref.watch(recapSummaryProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rekap & Backup'),
        actions: [
          TextButton.icon(
            onPressed: widget.onAddExpense,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Catat'),
          ),
        ],
      ),
      body: recap.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Gagal memuat rekap: $error'),
          ),
        ),
        data: (summary) => _buildRecap(context, summary),
      ),
    );
  }

  Widget _buildRecap(BuildContext context, RecapSummary summary) {
    final remindBackup = DateTime.now().day >= 28;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        if (remindBackup)
          Card(
            color: AppColors.amber.withValues(alpha: 0.14),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Waktunya amankan data bulan ini',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  FilledButton.tonal(
                    onPressed: _isBusy
                        ? null
                        : () => _runAction(
                            _sendBackup,
                            successMessage: 'Backup siap dibagikan.',
                          ),
                    child: const Text('Kirim Backup'),
                  ),
                ],
              ),
            ),
          ),
        _buildTrustScore(summary),
        const SizedBox(height: 14),
        _buildBadges(summary),
        const SizedBox(height: 14),
        _buildRecapCard(summary),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: _isBusy
              ? null
              : () => _runAction(
                  () => _shareRecap(summary),
                  successMessage: 'Kartu rekap siap dibagikan.',
                ),
          icon: const Icon(Icons.ios_share_rounded),
          label: const Text('Bagikan Kartu Rekap'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: _isBusy
              ? null
              : () => _runAction(
                  _exportAcademicReport,
                  successMessage: 'Laporan akademik berhasil dibuat.',
                ),
          icon: const Icon(Icons.picture_as_pdf_outlined),
          label: const Text('Export Laporan Akademik (PDF)'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: _isBusy
              ? null
              : () => _runAction(
                  _restoreBackup,
                  successMessage: 'Backup berhasil dipulihkan.',
                ),
          icon: const Icon(Icons.restore_rounded),
          label: const Text('Restore dari File Backup'),
        ),
        if (_isBusy) ...[
          const SizedBox(height: 14),
          const Center(child: CircularProgressIndicator()),
        ],
      ],
    );
  }

  Widget _buildTrustScore(RecapSummary summary) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            SizedBox(
              width: 64,
              height: 64,
              child: CircularProgressIndicator(
                value: summary.trustScore / 100,
                strokeWidth: 8,
                backgroundColor: AppColors.emerald.withValues(alpha: 0.16),
                color: AppColors.emerald,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Trust Score',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    '${summary.trustScore.toStringAsFixed(0)}% akuntabel',
                    style: const TextStyle(
                      color: AppColors.emerald,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '${summary.eligibleTransactionCount} transaksi perlu bukti',
                    style: const TextStyle(color: AppColors.muted),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadges(RecapSummary summary) {
    final badges = [
      (title: 'Anti-Bocos 7 Hari', unlocked: summary.antiBocosUnlocked),
      (title: 'Tangan Besi', unlocked: summary.ironHandUnlocked),
      (title: 'Akuntan Teladan', unlocked: summary.accountantUnlocked),
      (title: 'Surplus Master', unlocked: summary.surplusMasterUnlocked),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🏆 Lencana Offline',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              itemCount: badges.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 82,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final badge = badges[index];
                return Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: badge.unlocked
                        ? AppColors.amber.withValues(alpha: 0.14)
                        : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        badge.unlocked
                            ? Icons.workspace_premium_rounded
                            : Icons.lock_outline_rounded,
                        color: badge.unlocked
                            ? AppColors.amber
                            : AppColors.muted,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          badge.title,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecapCard(RecapSummary summary) {
    return RepaintBoundary(
      key: _recapCardKey,
      child: AspectRatio(
        aspectRatio: 9 / 16,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              colors: [Color(0xFF064E3B), AppColors.emerald],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'SakuBU',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TABUNGAN BULAN INI',
                    style: TextStyle(
                      color: Colors.white70,
                      letterSpacing: 1.2,
                      fontSize: 11,
                    ),
                  ),
                  Text(
                    '${summary.monthlySavingsPercent}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 54,
                      height: 1.1,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'REKOR STREAK',
                    style: TextStyle(
                      color: Colors.white70,
                      letterSpacing: 1.2,
                      fontSize: 11,
                    ),
                  ),
                  Text(
                    '${summary.longestStreak} hari 🔥',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  summary.mood,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
