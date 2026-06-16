import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resume_forge/models/resume_model.dart';
import 'package:resume_forge/widgets/resume_preview.dart';

void main() {
  testWidgets('Resume preview renders user data', (tester) async {
    final resume = ResumeModel.empty().copyWith(
      fullName: 'Luca Rossi',
      jobTitle: 'Software Engineer',
      email: 'luca@example.com',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ResumePreview(data: resume),
        ),
      ),
    );

    expect(find.text('LUCA ROSSI'), findsOneWidget);
    expect(find.text('Software Engineer'), findsOneWidget);
    expect(find.text('luca@example.com'), findsOneWidget);
  });
}
