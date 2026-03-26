import 'package:driving_school_student_demo/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DrivingSchoolStudentApp());

    expect(find.text('Жолооны сургалт'), findsOneWidget);
    expect(find.text('Үргэлжлүүлэх'), findsOneWidget);
  });
}
