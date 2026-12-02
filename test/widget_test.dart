import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alsadiq/main.dart';
import 'package:alsadiq/core/constants/app_strings.dart';

void main() {
  testWidgets('App smoke test - splash screen branding and navigation', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: AlSadiqApp(),
      ),
    );

    // Initial frame shows splash screen
    expect(find.text(AppStrings.appName), findsOneWidget);
    expect(find.text(AppStrings.appTagline), findsOneWidget);

    // Advance time past the splash timer (2200ms) + fade transition (500ms)
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    // Verify executive dashboard is presented
    expect(find.text(AppStrings.greetingBoss), findsOneWidget);
    expect(find.text(AppStrings.navDashboard), findsOneWidget);
    expect(find.text(AppStrings.navSuppliers), findsOneWidget);
  });
}
