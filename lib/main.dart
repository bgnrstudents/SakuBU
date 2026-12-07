import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/presentation/main_shell.dart';
import 'package:sakubu/core/providers/app_providers.dart';
import 'package:sakubu/core/theme/app_theme.dart';
import 'package:sakubu/features/onboarding/presentation/onboarding_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID');
  final database = await AppDatabase.open();
  runApp(
    ProviderScope(
      overrides: [appDatabaseProvider.overrideWithValue(database)],
      child: const SakuBuApp(),
    ),
  );
}

class SakuBuApp extends StatelessWidget {
  const SakuBuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SakuBU',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const AppRouter(),
    );
  }
}

class AppRouter extends ConsumerStatefulWidget {
  const AppRouter({super.key});

  @override
  ConsumerState<AppRouter> createState() => _AppRouterState();
}

class _AppRouterState extends ConsumerState<AppRouter> {
  late final Future<MasterVault?> _vault;

  @override
  void initState() {
    super.initState();
    _vault = _prepareApp();
  }

  Future<MasterVault?> _prepareApp() async {
    final database = ref.read(appDatabaseProvider);
    final vault = await database
        .select(database.masterVaults)
        .getSingleOrNull();
    if (vault != null) {
      await ref.read(evaluatePastDaysProvider).call();
    }
    return vault;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<MasterVault?>(
      future: _vault,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Gagal membuka brankas: ${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.coral),
                ),
              ),
            ),
          );
        }
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return snapshot.data == null
            ? const OnboardingScreen()
            : const MainShell();
      },
    );
  }
}
