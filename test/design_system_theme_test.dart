import 'package:ally/design_system/themes/app_theme.dart';
import 'package:ally/design_system/components/ally_brand.dart';
import 'package:ally/design_system/tokens/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('light theme uses logo blue on blue surfaces', (
    WidgetTester tester,
  ) async {
    final ThemeData theme = AppTheme.build(
      themeName: AppTheme.light,
      platformBrightness: Brightness.light,
    );

    await tester.pumpWidget(MaterialApp(theme: theme, home: const SizedBox()));

    expect(AllyBrandColors.blue, const Color(0xFF328EDB));
    expect(theme.colorScheme.primary, AllyBrandColors.lightPrimary);
    expect(theme.colorScheme.onPrimary, AllyBrandColors.lightOnPrimary);
    expect(
      _contrastRatio(theme.colorScheme.primary, theme.colorScheme.onPrimary),
      greaterThanOrEqualTo(4.5),
    );
    expect(
      theme.colorScheme.primary.computeLuminance(),
      inInclusiveRange(0.1, 0.3),
    );
    expect(
      HSLColor.fromColor(theme.colorScheme.primary).saturation,
      greaterThan(0.4),
    );
    expect(theme.scaffoldBackgroundColor, VertexLightColors.background);
    expect(
      theme.scaffoldBackgroundColor.computeLuminance(),
      greaterThan(0.7),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('dark theme keeps the blue identity on deep blue surfaces', (
    WidgetTester tester,
  ) async {
    final ThemeData theme = AppTheme.build(
      themeName: AppTheme.dark,
      platformBrightness: Brightness.dark,
    );

    await tester.pumpWidget(MaterialApp(theme: theme, home: const SizedBox()));

    expect(theme.colorScheme.primary, AllyBrandColors.darkPrimary);
    expect(theme.colorScheme.onPrimary, AllyBrandColors.darkOnPrimary);
    expect(
      _contrastRatio(theme.colorScheme.primary, theme.colorScheme.onPrimary),
      greaterThanOrEqualTo(4.5),
    );
    expect(
      theme.colorScheme.primary.computeLuminance(),
      inInclusiveRange(0.1, 0.3),
    );
    expect(
      HSLColor.fromColor(theme.colorScheme.primary).saturation,
      greaterThan(0.4),
    );
    expect(theme.scaffoldBackgroundColor, VertexDarkColors.background);
    expect(tester.takeException(), isNull);
  });

  testWidgets('full-color and monochrome Ally marks load', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Row(
            children: [
              AllyMark(),
              AllyMark(monochrome: Colors.black),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(AllyMark), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });
}

double _contrastRatio(Color first, Color second) {
  final double firstLuminance = first.computeLuminance();
  final double secondLuminance = second.computeLuminance();
  final double lighter = firstLuminance > secondLuminance
      ? firstLuminance
      : secondLuminance;
  final double darker = firstLuminance > secondLuminance
      ? secondLuminance
      : firstLuminance;
  return (lighter + 0.05) / (darker + 0.05);
}
