import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sakubu/core/providers/app_providers.dart';
import 'package:sakubu/core/theme/app_theme.dart';
import 'package:sakubu/features/vault/domain/entities/vault_setup.dart';
import 'package:sakubu/features/vault/presentation/home_screen.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController(text: '12000000');
  final _monthsController = TextEditingController(text: '6');
  final _academicController = TextEditingController(text: '900000');
  final _dormController = TextEditingController(text: '0');
  final _currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );

  bool _isPreset = true;
  bool _isSaving = false;
  DormScheme _dormScheme = DormScheme.none;
  int _operationalPct = 55;
  int _rewardPct = 10;
  String? _error;

  int get _amount => int.tryParse(_amountController.text) ?? 0;
  int get _months => int.tryParse(_monthsController.text) ?? 0;
  int get _academic => int.tryParse(_academicController.text) ?? 0;
  int get _dormCost => int.tryParse(_dormController.text) ?? 0;
  int get _savingsPct => 100 - _operationalPct - _rewardPct;

  int get _previewGross {
    final lumpSum = _dormScheme == DormScheme.lumpSum ? _dormCost : 0;
    final remaining = _amount - lumpSum;
    return _months <= 0 || remaining <= 0 ? 0 : remaining ~/ _months;
  }

  int get _previewNet {
    final monthlyDorm = _dormScheme == DormScheme.monthly ? _dormCost : 0;
    return _previewGross > monthlyDorm ? _previewGross - monthlyDorm : 0;
  }

  @override
  void dispose() {
    _amountController.dispose();
    _monthsController.dispose();
    _academicController.dispose();
    _dormController.dispose();
    super.dispose();
  }

  void _selectPreset() {
    setState(() {
      _isPreset = true;
      _amountController.text = '12000000';
      _monthsController.text = '6';
      _academicController.text = '900000';
    });
  }

  void _selectCustom() {
    setState(() {
      if (_isPreset) {
        _amountController.text = '';
        _monthsController.text = '';
        _academicController.text = '0';
      }
      _isPreset = false;
    });
  }

  Future<void> _initialize() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final setup = VaultSetup(
      totalAmount: _amount,
      totalMonths: _months,
      academicAmount: _academic,
      dormCost: _dormCost,
      dormScheme: _dormScheme,
      splitOperationalPct: _operationalPct,
      splitRewardPct: _rewardPct,
      splitSavingsPct: _savingsPct,
    );

    setState(() {
      _isSaving = true;
      _error = null;
    });
    try {
      await ref.read(initializeVaultProvider).call(setup);
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Brankas belum dapat dibuat: $error';
      });
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Siapkan SakuBU')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              Text(
                'Biar uang beasiswa terencana sejak awal.',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                'Atur brankas, kantong kos, dan pembagian bulananmu.',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 22),
              _buildPresetSelector(),
              const SizedBox(height: 18),
              _buildBudgetFields(),
              const SizedBox(height: 18),
              _buildDormSetup(),
              const SizedBox(height: 18),
              _buildSplitPreview(),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: const TextStyle(color: AppColors.coral)),
              ],
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _isSaving ? null : _initialize,
                child: _isSaving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Buat Brankas & Mulai'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPresetSelector() {
    return Row(
      children: [
        Expanded(
          child: _SetupChoice(
            selected: _isPreset,
            title: 'Preset BU',
            subtitle: 'Rp12 jt · 6 bulan',
            onTap: _selectPreset,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _SetupChoice(
            selected: !_isPreset,
            title: 'Custom',
            subtitle: 'Atur sendiri',
            onTap: _selectCustom,
          ),
        ),
      ],
    );
  }

  Widget _buildBudgetFields() {
    return _SectionCard(
      title: 'Dana beasiswa',
      child: Column(
        children: [
          _MoneyField(
            controller: _amountController,
            label: 'Total dana hidup',
            enabled: !_isPreset,
            onChanged: (_) => setState(() {}),
            validator: (value) => _positiveIntegerError(value, 'Total dana'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _MoneyField(
                  controller: _monthsController,
                  label: 'Jumlah bulan',
                  enabled: !_isPreset,
                  onChanged: (_) => setState(() {}),
                  validator: (value) =>
                      _positiveIntegerError(value, 'Jumlah bulan'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MoneyField(
                  controller: _academicController,
                  label: 'Dana akademik',
                  enabled: !_isPreset,
                  onChanged: (_) => setState(() {}),
                  validator: (value) =>
                      _nonNegativeIntegerError(value, 'Dana akademik'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDormSetup() {
    return _SectionCard(
      title: 'Komitmen kos',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            children: DormScheme.values.map((scheme) {
              return ChoiceChip(
                label: Text(_dormLabel(scheme)),
                selected: _dormScheme == scheme,
                onSelected: (_) => setState(() => _dormScheme = scheme),
              );
            }).toList(),
          ),
          if (_dormScheme != DormScheme.none) ...[
            const SizedBox(height: 12),
            _MoneyField(
              controller: _dormController,
              label: _dormScheme == DormScheme.lumpSum
                  ? 'Bayar kos di muka'
                  : 'Kos per bulan',
              onChanged: (_) => setState(() {}),
              validator: (value) =>
                  _nonNegativeIntegerError(value, 'Biaya kos'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSplitPreview() {
    final operational = _previewNet * _operationalPct ~/ 100;
    final reward = _previewNet * _rewardPct ~/ 100;
    final savings = _previewNet - operational - reward;
    final dailyLimit = operational ~/ 30;

    return _SectionCard(
      title: 'Pembagian jatah bulanan',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SplitSlider(
            title: 'Operasional',
            color: AppColors.emerald,
            value: _operationalPct,
            onChanged: (value) {
              setState(() {
                _operationalPct = value.round();
                if (_rewardPct > 100 - _operationalPct) {
                  _rewardPct = 100 - _operationalPct;
                }
              });
            },
          ),
          _SplitSlider(
            title: 'Self-Reward',
            color: AppColors.amber,
            value: _rewardPct,
            max: 100 - _operationalPct,
            onChanged: (value) => setState(() => _rewardPct = value.round()),
          ),
          const Divider(height: 24),
          _PreviewLine(
            label: 'Operasional ($_operationalPct%)',
            amount: _currency.format(operational),
          ),
          _PreviewLine(
            label: 'Self-Reward ($_rewardPct%)',
            amount: _currency.format(reward),
          ),
          _PreviewLine(
            label: 'Tabungan ($_savingsPct%)',
            amount: _currency.format(savings),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.emerald.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Perkiraan Batas Aman Hari Ini: ${_currency.format(dailyLimit)}',
              style: const TextStyle(
                color: AppColors.emerald,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String? _positiveIntegerError(String? value, String label) {
    final number = int.tryParse(value ?? '');
    if (number == null || number <= 0) return '$label harus lebih dari 0.';
    return null;
  }

  String? _nonNegativeIntegerError(String? value, String label) {
    final number = int.tryParse(value ?? '');
    if (number == null || number < 0) return '$label tidak boleh negatif.';
    return null;
  }

  String _dormLabel(DormScheme scheme) => switch (scheme) {
    DormScheme.none => 'Tidak ada',
    DormScheme.lumpSum => 'Sekali di muka',
    DormScheme.monthly => 'Per bulan',
  };
}

class _SetupChoice extends StatelessWidget {
  const _SetupChoice({
    required this.selected,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final bool selected;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: selected ? AppColors.emerald.withValues(alpha: 0.08) : null,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: AppColors.muted)),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}

class _MoneyField extends StatelessWidget {
  const _MoneyField({
    required this.controller,
    required this.label,
    required this.validator,
    this.enabled = true,
    this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String> validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: onChanged,
      validator: validator,
      decoration: InputDecoration(labelText: label),
    );
  }
}

class _SplitSlider extends StatelessWidget {
  const _SplitSlider({
    required this.title,
    required this.color,
    required this.value,
    required this.onChanged,
    this.max = 100,
  });

  final String title;
  final Color color;
  final int value;
  final int max;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Text(title)),
            Text('$value%', style: TextStyle(color: color)),
          ],
        ),
        Slider(
          value: value.toDouble().clamp(0, max.toDouble()),
          min: 0,
          max: max == 0 ? 1 : max.toDouble(),
          activeColor: color,
          onChanged: max == 0 ? null : onChanged,
        ),
      ],
    );
  }
}

class _PreviewLine extends StatelessWidget {
  const _PreviewLine({required this.label, required this.amount});

  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
