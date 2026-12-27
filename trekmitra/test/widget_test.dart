import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trekmitra/pages/dashboard_page.dart';
import 'package:trekmitra/pages/login_page.dart';
import 'package:trekmitra/repositories/local_auth_repository.dart';

Future<void> signUp() {
  return LocalAuthRepository().signUp(
    fullName: "Test User",
    email: "test@example.com",
    password: "password123",
    securityQuestion: "In which town were you born?",
    securityAnswer: "Pokhara",
  );
}

Future<void> signIn(WidgetTester tester, String password) async {
  await tester.pumpWidget(const MaterialApp(home: LoginPage()));
  await tester.enterText(find.byType(TextFormField).at(0), "test@example.com");
  await tester.enterText(find.byType(TextFormField).at(1), password);
  await tester.tap(find.text("Sign In"));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test("repository returns the user only for matching details", () async {
    final repository = LocalAuthRepository();
    expect(await repository.login("test@example.com", "password123"), isNull);

    await signUp();
    expect(
      await repository.login("TEST@example.com ", "password123"),
      isNotNull,
    );
    expect(await repository.login("test@example.com", "wrong"), isNull);
    expect(await repository.login("other@example.com", "password123"), isNull);
  });

  testWidgets("wrong password stays on login", (tester) async {
    await signUp();
    await signIn(tester, "wrongpassword");
    expect(find.text("Wrong email or password"), findsOneWidget);
    expect(find.byType(DashboardPage), findsNothing);
  });

  testWidgets("correct password opens the dashboard", (tester) async {
    await signUp();
    await signIn(tester, "password123");
    expect(find.byType(DashboardPage), findsOneWidget);
  });

  testWidgets("dashboard searches and saves treks", (tester) async {
    await signUp();
    await signIn(tester, "password123");

    await tester.tap(find.text("Explore"));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), "langtang");
    await tester.pumpAndSettle();
    expect(find.text("Langtang Valley"), findsOneWidget);
    expect(find.text("Everest Base Camp"), findsNothing);

    await tester.tap(find.byTooltip("Save trek"));
    await tester.tap(find.text("Saved"));
    await tester.pumpAndSettle();
    expect(find.text("Langtang Valley"), findsOneWidget);
    expect(find.byTooltip("Remove from saved"), findsOneWidget);
  });
}
