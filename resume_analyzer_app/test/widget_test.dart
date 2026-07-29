import 'package:flutter_test/flutter_test.dart';
import 'package:resume_analyzer_app/main.dart';

void main() {
  testWidgets('Resume Analyzer app loads', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const ResumeAnalyzerApp());

    // Verify the root widget is created
    expect(find.byType(ResumeAnalyzerApp), findsOneWidget);
  });
}