class RouteNames {
  RouteNames._();

  // --- Auth ---
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String otpVerification = '/otp-verification';
  static const String forgotPassword = '/forgot-password';

  // --- Shell (bottom nav) ---
  static const String home = '/home';
  static const String bookings = '/bookings';
  static const String projects = '/projects';
  static const String gallery = '/gallery';
  static const String profile = '/profile';

  // --- Booking sub-pages ---
  static const String packageDetail = 'catalog/:serviceId';
  static const String dateSlot = 'date-slot';
  static const String reviewPayment = 'review';
  static const String confirmation = 'confirmation';

  // --- Projects sub-pages ---
  static const String projectDetail = ':projectId';

  // --- Gallery sub-pages ---
  static const String imageAnnotation = ':projectId/annotate/:photoId';

  // --- Non-shell deep links ---
  static const String documents = '/documents';
  static const String notifications = '/notifications';
  static const String invoiceDetail = '/financial/invoice/:invoiceId';
}
