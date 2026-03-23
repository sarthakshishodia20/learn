import 'package:flutter_test/flutter_test.dart';
import 'package:learn/app/app.dart';

void main(){
  testWidgets("Hello World Test", (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());
    expect(find.text("Hello World"), findsOneWidget); // return  true because text is found
    // expect(find.text("Hello World01!"), findsOneWidget); return error because text is not found
  });
}