
import 'package:flutter_test/flutter_test.dart';
import 'package:my_first_app/lab10/lab10_app.dart';

void main() {
  testWidgets('Lab 10 hien thi man hinh quan ly chi tieu',
      (WidgetTester tester) async {
    await tester.pumpWidget(const Lab10App());

    expect(find.text('Tổng quan tài chính'), findsOneWidget);
    expect(find.text('Giao dịch'), findsOneWidget);
    expect(find.text('Thống kê'), findsOneWidget);
    expect(find.text('Thêm giao dịch'), findsOneWidget);

    await tester.tap(find.text('Thống kê'));
    await tester.pumpAndSettle();

    expect(find.text('Thống kê tài chính'), findsOneWidget);
  });
}
