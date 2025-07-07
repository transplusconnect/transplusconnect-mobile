class ApiRoute {
  //base url
  static String baseAPIUrl = "https://api.transplusconnect.fr/api/";

  //auth routes
  static String login = "login";
  static String register = "register";
  static String verifyEmail = "verify-email";
  static String validate2FA = "validate-2fa";
  static String resendVerificationCode = "resend-verification-code";
  static String resend2FACode = "resend-2fa-code";
  static String forgotPassword = "forgot-password";
  static String resetPassword = "reset-password";
  static String logout = "logout";
  static String connectedUser = "connected-user";
  static String socialRegister = "auth/social-register";
  static String socialLogin = "auth/social-login";
  static String changePassword = "users/change-password";
  static String deleteAccount = "users/soft-delete";

  // natures routes
  static String natures = 'natures';
  static String getNatureById(String id) => 'natures/$id';

  // orders routes
  static String createOrder = 'orders';
  static String getOrders = 'current-user/orders';
  static String getOrderById(String id) => 'orders/$id';
  static String getOrderLocations(String id) => 'orders/$id/locations';
  static String acceptOrder(String id)=>'orders/$id/assign-transporter';
  static String setOnRoad(String id)=>'orders/$id/status/on_road';
  static String setOnDelivery(String id)=>'orders/$id/status/on_delivered';
  static String deliver(String id)=>'orders/$id/status/delivered';
  static String getPendingOrders = 'orders/pending';
  static String getCurrentTransporterAssignedOrders = 'current-transporter/orders';



  // transporters routes
  static String transporters = 'transporters';
  static String userTransporterInfo = 'users/transporter';


  // notifications routes
  static String notifications = 'notifications';

  // users routes
  static String users = 'users';


  // payment routes
  static String createPayment = 'payments';
  
}
