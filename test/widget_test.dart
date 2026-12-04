import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/providers/app_providers.dart';
import 'package:sakubu/main.dart';

void main() {
  testWidgets('a new install opens the onboarding flow', (tester) async {
    final database = AppDatabase(NativeDatabase.memory());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SakuBuApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Siapkan SakuBU'), findsOneWidget);
    expect(find.text('Preset BU'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(database.close);
  });
}
