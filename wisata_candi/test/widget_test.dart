import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wisata_candi/main.dart';

void main() {
  testWidgets('Halaman utama menampilkan judul Wisata Candi',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    expect(find.text('Wisata Candi'), findsOneWidget);
  });
}
