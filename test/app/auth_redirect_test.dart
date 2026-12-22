import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/app/router.dart';
import 'package:health_app/app/routes.dart';

void main() {
  test('signed out user is sent to onboarding', () {
    expect(
      authRedirect(signedIn: false, location: AppRoutes.labs),
      AppRoutes.onboarding,
    );
    expect(authRedirect(signedIn: false, location: AppRoutes.login), isNull);
    expect(
      authRedirect(signedIn: false, location: AppRoutes.onboarding),
      isNull,
    );
  });

  test('signed in user skips auth screens', () {
    expect(
      authRedirect(signedIn: true, location: AppRoutes.login),
      AppRoutes.home,
    );
    expect(
      authRedirect(signedIn: true, location: AppRoutes.onboarding),
      AppRoutes.home,
    );
    expect(authRedirect(signedIn: true, location: AppRoutes.meds), isNull);
  });
}
