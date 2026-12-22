import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/widgets/app_shell.dart';
import '../features/auth/presentation/auth_providers.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/onboarding_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/labs/presentation/indicator_screen.dart';
import '../features/labs/presentation/labs_screen.dart';
import '../features/meds/presentation/add_medication_screen.dart';
import '../features/meds/presentation/meds_screen.dart';
import '../features/plan/presentation/plan_screen.dart';
import '../features/profile/presentation/personal_data_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/scan/presentation/review_screen.dart';
import '../features/scan/presentation/scan_screen.dart';
import '../features/summary/presentation/summary_screen.dart';
import '../features/visits/presentation/visit_form_screen.dart';
import '../features/visits/presentation/visits_screen.dart';
import 'routes.dart';

part 'router.g.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  // Роутер живёт всё время; о входе и выходе узнаёт через listenable,
  // а не через watch, чтобы не пересоздаваться и не терять стек.
  final signedInUser = ValueNotifier<String?>(ref.read(currentUserIdProvider));
  ref
    ..listen(currentUserIdProvider, (_, id) => signedInUser.value = id)
    ..onDispose(signedInUser.dispose);

  final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.home,
    refreshListenable: signedInUser,
    redirect: (context, state) => authRedirect(
      signedIn: signedInUser.value != null,
      location: state.matchedLocation,
    ),
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) =>
            LoginScreen(signUp: state.uri.queryParameters['mode'] == 'signup'),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.plan,
                builder: (context, state) => const PlanScreen(),
                routes: [
                  GoRoute(
                    path: 'visits',
                    builder: (context, state) => const VisitsScreen(),
                    routes: [
                      GoRoute(
                        path: 'new',
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => const VisitFormScreen(),
                      ),
                      GoRoute(
                        path: ':visitId/edit',
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => VisitFormScreen(
                          visitId: state.pathParameters['visitId'],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.labs,
                builder: (context, state) => const LabsScreen(),
                routes: [
                  GoRoute(
                    path: 'indicator/:indicatorId',
                    builder: (context, state) => IndicatorScreen(
                      indicatorId: state.pathParameters['indicatorId']!,
                    ),
                  ),
                  GoRoute(
                    path: 'scan',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const ScanScreen(),
                    routes: [
                      GoRoute(
                        path: 'review',
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => const ReviewScreen(),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.meds,
                builder: (context, state) => const MedsScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const AddMedicationScreen(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfileScreen(),
                routes: [
                  GoRoute(
                    path: 'personal',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const PersonalDataScreen(),
                  ),
                  GoRoute(
                    path: 'summary',
                    builder: (context, state) => const SummaryScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}

/// Без сессии доступны только приветствие и вход; с сессией туда не пускаем.
String? authRedirect({required bool signedIn, required String location}) {
  final onAuthScreen =
      location == AppRoutes.onboarding || location == AppRoutes.login;
  if (!signedIn && !onAuthScreen) return AppRoutes.onboarding;
  if (signedIn && onAuthScreen) return AppRoutes.home;
  return null;
}
