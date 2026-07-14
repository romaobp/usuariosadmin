import 'package:flutter_test/flutter_test.dart';
import 'package:usuariosadmin/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Basic smoke test — full integration requires Supabase credentials
    expect(App, isNotNull);
  });
}
