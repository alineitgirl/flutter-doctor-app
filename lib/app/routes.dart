/// Пути маршрутов. Номера соответствуют артбордам на холсте с макетами.
abstract final class AppRoutes {
  static const onboarding = '/onboarding'; // 01
  static const login = '/login'; // 02
  static const signUp = '/login?mode=signup'; // 02, регистрация
  static const home = '/home'; // 03
  static const plan = '/plan'; // 04
  static const visits = '/plan/visits'; // 05
  static const newVisit = '/plan/visits/new'; // 10
  static String editVisit(String id) => '/plan/visits/$id/edit'; // 10
  static const labs = '/labs'; // 06
  static const scan = '/labs/scan'; // 08
  static const scanReview = '/labs/scan/review'; // 09
  static String indicator(String id) => '/labs/indicator/$id'; // 07
  static const meds = '/meds'; // 11
  static const newMedication = '/meds/new';
  static const profile = '/profile'; // 13
  static const personalData = '/profile/personal'; // 13, личные данные
  static const summary = '/profile/summary'; // 12
}
