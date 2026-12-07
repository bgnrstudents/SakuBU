import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:sakubu/core/database/database_values.dart';
import 'package:sakubu/core/providers/app_providers.dart';
import 'package:sakubu/core/theme/app_theme.dart';
import 'package:sakubu/core/utils/receipt_storage_service.dart';
import 'package:path/path.dart' as p;

class ExpenseEntryResult {
  const ExpenseEntryResult({
    required this.transactionId,
    required this.showUndo,
  });

  final int transactionId;
  final bool showUndo;
}

class LaunchToInputBottomSheet extends ConsumerStatefulWidget {
  const LaunchToInputBottomSheet({this.initialReceiptPath, super.key});

  final String? initialReceiptPath;

  @override
  ConsumerState<LaunchToInputBottomSheet> createState() =>
      _LaunchToInputBottomSheetState();
}

class _LaunchToInputBottomSheetState
    extends ConsumerState<LaunchToInputBottomSheet> {
  static final _currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );
  static const _quickPresets = [
    (label: 'Makan Rp15.000', amount: 15000, tag: 'Makan'),
    (label: 'Kopi Rp10.000', amount: 10000, tag: 'Kopi'),
    (label: 'Bensin Rp20.000', amount: 20000, tag: 'Transport'),
    (label: 'Print Rp5.000', amount: 5000, tag: 'Print/ATK'),
  ];

  String _digits = '';
  String _walletType = WalletType.operational;
  late String _categoryTag = _defaultTag;
  String? _receiptPath;
  String? _receiptName;
  bool _isSaving = false;
  String? _error;

  int get _amount => int.tryParse(_digits) ?? 0;
  bool get _requiresProof =>
      _amount >= 50000 || _walletType == WalletType.academic;

  String get _defaultTag {
    if (_walletType == WalletType.academic) return 'Buku/Modul';
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour <= 10) return 'Sarapan';
    if (hour >= 11 && hour <= 14) return 'Makan Siang';
    if (hour >= 15 && hour <= 21) return 'Makan Malam/Jajan';
    return 'Lainnya';
  }

  @override
  void initState() {
    super.initState();
    _receiptPath = widget.initialReceiptPath;
    if (_receiptPath != null) {
      _receiptName = p.basename(_receiptPath!);
    }
  }

  List<String> get _categoryTags {
    final tags = _walletType == WalletType.academic
        ? <String>['Buku/Modul', 'Print/ATK', 'Kuota/Internet', 'Tools/Lisensi']
        : <String>[
            _defaultTag,
            'Makan',
            'Kopi',
            'Transport',
            'Print/ATK',
            'Lainnya',
          ];
    if (!tags.contains(_categoryTag)) tags.insert(0, _categoryTag);
    return tags.toSet().toList();
  }

  void _selectWallet(String walletType) {
    setState(() {
      _walletType = walletType;
      _categoryTag = walletType == WalletType.academic
          ? 'Buku/Modul'
          : _defaultTagFor(walletType);
      _error = null;
    });
  }

  String _defaultTagFor(String walletType) {
    if (walletType == WalletType.academic) return 'Buku/Modul';
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour <= 10) return 'Sarapan';
    if (hour >= 11 && hour <= 14) return 'Makan Siang';
    if (hour >= 15 && hour <= 21) return 'Makan Malam/Jajan';
    return 'Lainnya';
  }

  void _pressKey(String key) {
    HapticFeedback.selectionClick();
    setState(() {
      _error = null;
      if (key == 'backspace') {
        if (_digits.isNotEmpty) {
          _digits = _digits.substring(0, _digits.length - 1);
        }
        return;
      }
      if (_digits.length >= 12) return;
      if (_digits.isEmpty && key == '000') return;
      _digits += key;
      if (int.tryParse(_digits) == null) _digits = '';
    });
  }

  Future<void> _pickReceipt() async {
    try {
      final source = await showModalBottomSheet<ImageSource>(
        context: context,
        builder: (context) => SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: const Text('Ambil foto'),
                onTap: () => Navigator.pop(context, ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Pilih dari galeri'),
                onTap: () => Navigator.pop(context, ImageSource.gallery),
              ),
            ],
          ),
        ),
      );
      if (source == null) return;
      final file = await ImagePicker().pickImage(source: source);
      if (!mounted || file == null) return;
      final compressedPath = await const ReceiptStorageService()
          .compressAndStore(file.path);
      if (!mounted) return;
      setState(() {
        _receiptPath = compressedPath;
        _receiptName = p.basename(compressedPath);
        _error = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = 'Gagal memilih bukti: $error');
    }
  }

  Future<void> _saveExpense({bool quickPreset = false}) async {
    if (_amount <= 0) {
      setState(() => _error = 'Masukkan nominal pengeluaran terlebih dahulu.');
      return;
    }

    setState(() {
      _isSaving = true;
      _error = null;
    });
    try {
      final id = await ref
          .read(recordExpenseProvider)
          .call(
            walletType: _walletType,
            amount: _amount,
            categoryTag: _categoryTag,
            receiptPath: _receiptPath,
          );
      if (!mounted) return;
      Navigator.of(context)
          .pop(ExpenseEntryResult(transactionId: id, showUndo: quickPreset));
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = 'Pengeluaran belum tersimpan: $error');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _saveQuickPreset({
    required int amount,
    required String categoryTag,
  }) async {
    setState(() {
      _digits = amount.toString();
      _categoryTag = categoryTag;
    });
    await _saveExpense(quickPreset: true);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(18, 0, 18, bottomInset + 16),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Catat pengeluaran',
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                IconButton(
                  tooltip: 'Tutup',
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            _buildWalletSelector(),
            const SizedBox(height: 10),
            _buildAmountDisplay(),
            const SizedBox(height: 10),
            _buildCategorySelector(),
            if (_walletType == WalletType.operational) ...[
              const SizedBox(height: 12),
              _buildQuickPresets(),
            ],
            const SizedBox(height: 8),
            _buildNumpad(),
            const SizedBox(height: 10),
            _buildReceiptButton(),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error!, style: const TextStyle(color: AppColors.coral)),
            ],
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _isSaving ? null : () => _saveExpense(),
              child: _isSaving
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Simpan pengeluaran'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWalletSelector() {
    const wallets = [
      (type: WalletType.operational, label: 'Operasional'),
      (type: WalletType.selfReward, label: 'Self-Reward'),
      (type: WalletType.academic, label: 'Akademik'),
    ];
    return Wrap(
      spacing: 8,
      children: wallets.map((wallet) {
        final selected = _walletType == wallet.type;
        return ChoiceChip(
          label: Text(wallet.label),
          selected: selected,
          onSelected: (_) => _selectWallet(wallet.type),
          selectedColor: AppColors.emerald.withValues(alpha: 0.16),
          side: BorderSide(
            color: selected ? AppColors.emerald : const Color(0xFFE2E8F0),
          ),
          labelStyle: TextStyle(
            color: selected ? AppColors.emerald : AppColors.ink,
            fontWeight: FontWeight.w600,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildAmountDisplay() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'NOMINAL',
            style: TextStyle(
              color: AppColors.muted,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            alignment: Alignment.centerLeft,
            fit: BoxFit.scaleDown,
            child: Text(
              _currency.format(_amount),
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySelector() {
    return DropdownButtonFormField<String>(
      initialValue: _categoryTags.contains(_categoryTag)
          ? _categoryTag
          : _categoryTags.first,
      decoration: const InputDecoration(labelText: 'Tag pengeluaran'),
      items: _categoryTags
          .map((tag) => DropdownMenuItem(value: tag, child: Text(tag)))
          .toList(),
      onChanged: (value) {
        if (value != null) setState(() => _categoryTag = value);
      },
    );
  }

  Widget _buildQuickPresets() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Simpan cepat',
          style: TextStyle(
            color: AppColors.muted,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _quickPresets.map((preset) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ActionChip(
                  label: Text(preset.label),
                  onPressed: _isSaving
                      ? null
                      : () => _saveQuickPreset(
                          amount: preset.amount,
                          categoryTag: preset.tag,
                        ),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                  backgroundColor: Colors.white,
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildNumpad() {
    const keys = [
      '1',
      '2',
      '3',
      '4',
      '5',
      '6',
      '7',
      '8',
      '9',
      '000',
      '0',
      'backspace',
    ];
    return GridView.builder(
      itemCount: keys.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisExtent: 54,
        crossAxisSpacing: 8,
        mainAxisSpacing: 6,
      ),
      itemBuilder: (context, index) {
        final key = keys[index];
        final isBackspace = key == 'backspace';
        return Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: _isSaving ? null : () => _pressKey(key),
            child: Center(
              child: isBackspace
                  ? const Icon(Icons.backspace_outlined)
                  : Text(
                      key,
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildReceiptButton() {
    return OutlinedButton.icon(
      onPressed: _pickReceipt,
      icon: Icon(
        _receiptPath == null ? Icons.add_a_photo_outlined : Icons.check_circle,
      ),
      label: Text(
        _receiptPath == null
            ? 'Lampirkan Bukti SS/Struk${_requiresProof ? ' • Disarankan' : ''}'
            : 'Bukti terlampir: $_receiptName',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        foregroundColor: _requiresProof ? AppColors.amber : AppColors.ink,
        side: BorderSide(
          color: _requiresProof ? AppColors.amber : const Color(0xFFCBD5E1),
          width: _requiresProof ? 2 : 1,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
