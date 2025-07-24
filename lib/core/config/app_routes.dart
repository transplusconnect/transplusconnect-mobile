class AppRoute {
  static String onBoarding = '/onboarding';
  static String register = '/register';
  static String login = '/login';
  static String forgetPassword = '/forgetpassword';
  static String resetPassword = '/resetpassword';
  static String mailVerification = '/mail-verification';
  static String mailVerificationSuccess = '/mail-verification-success';
  static String chooseRole = '/choose-role';

  // Start Up View
  static String startUpView = '/';
  static String tempRoute = '/temp';
  static String orderDetails = '/order-details';

  //Orders
  static String createOrder = '/create-order';
  static String successfulOrder = '/order-success';

  // Driver Auth
  static String driverAuthBegin = '/driver-auth-begin';
  static String driverAuthDocsID = '/driver-auth-docs-ID';
  static String driverAuthDocsCar = '/driver-auth-docs-car';
  static String driverAuthDocsPro = '/driver-auth-docs-pro';
  static String driverAuthInfosBank = '/driver-auth-infos-bank';
  static String driverAuthState = '/driver-auth-state';
  static String driverHomeScreen = '/driver-home-screen';


  // Notifications
  static String notifications = '/notifications';
  static String notificationDetails = '/notifications/details';

  // Profile
  static String payment = '/payment';
  static String userInfos = '/user-infos';


  // privacy policy
  static String privacyPolicy = '/privacy-policy';
  static String termsAndConditions = '/terms-and-conditions';
  static String privacyPolicyFromRegister = "$register/privacy-policy";
  static String termsAndConditionsFromRegister = "$register/terms-and-conditions";
}
