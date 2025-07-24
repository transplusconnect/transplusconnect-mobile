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
  static String setOnDelivery(String id)=>'orders/$id/status/on_delivery';
  static String deliver(String id)=>'orders/$id/status/delivered';
  static String getPendingOrders = 'orders/pending';
  static String getCurrentTransporterAssignedOrders = 'current-transporter/orders';
  static String addReview ='reviews';



  // transporters routes
  static String transporters = 'transporters';
  static String userTransporterInfo = 'users/transporter';
  static String getTransporterById(String id) => 'transporters/$id';



  // notifications routes
  static String notifications = 'notifications';
  static String notification(String id) => 'notifications/$id';
  static String unreadNotifications = 'notifications/unread';
  static String readNotifications = 'notifications/read';
  static String markAllNotificationsAsRead = 'notifications/read/all';
  static String markNotificationAsRead(String id) => 'notifications/$id/read';
  static String markNotificationAsUnread(String id)=>'notifications/$id/unread';

  // users routes
  static String users = 'users';


  // payment routes
  static String createPayment = 'payments';

  // promotions routes
  static String getAvailablePromotions = 'promotions/available';
  static String checkPromotionUsability (String code)=>'promotions/usable/$code';
  
}
