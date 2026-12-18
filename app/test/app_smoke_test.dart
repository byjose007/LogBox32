import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/app/router.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/main.dart';
import 'package:logbox/session/session.dart';

class _Sink implements AlertSink {
  @override
  Future<void> notify({required String ruleId, required int severity, required String title, required String body}) async {}
}

void main() {
  setUpAll(() => initializeDateFormatting('es'));

  testWidgets('la app arranca en Inicio y navega por las pestañas', (tester) async {
    final db = AppDatabase(DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true));
    addTearDown(() => tester.runAsync(db.close));
    await tester.runAsync(() => db.into(db.vehicles).insert(VehiclesCompanion.insert(name: 'RAV4', odometerKm: const Value(150000))));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [dbProvider.overrideWithValue(db), alertSinkProvider.overrideWithValue(_Sink())],
        child: LogBoxApp(router: buildRouter(initial: '/home')),
      ),
    );
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pump();
    expect(find.text('RAV4'), findsOneWidget);
    expect(find.text('Salud del vehículo'), findsOneWidget);

    for (final tab in ['En vivo', 'Viajes', 'Salud', 'Más']) {
      await tester.tap(find.text(tab).last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }
    expect(find.text('Códigos de avería'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
