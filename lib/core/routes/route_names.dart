class RouteNames {
  RouteNames._();

  // --- Splash (entry point) ---
  static const String splash = '/splash';

  // --- Onboarding (first launch only) ---
  static const String onboarding = '/onboarding';

  // --- Public (no auth) ---
  static const String guestHome = '/';
  static const String servicePortfolio = '/explore/:serviceId';

  // --- Auth ---
  static const String login = '/login';
  static const String forgotPassword = '/forgot-password';
  static const String setPassword = '/set-password';

  // --- Post-auth onboarding ---
  static const String agreement = '/agreement';

  // --- Add-ons ---
  static const String addOn = '/add-on';

  // --- Payment gate (shown after first login) ---
  static const String paymentGate = '/payment-gate';

  // --- Shell (bottom nav) ---
  static const String home = '/home'; // client portal dashboard
  static const String portfolio = '/portfolio'; // public portfolio inside shell
  static const String orders = '/orders';
  static const String gallery = '/gallery';
  static const String support = '/support';

  // --- Orders sub-pages ---
  static const String orderDetail = ':orderId';

  // --- Legacy booking routes (kept for backward compat while being phased out) ---
  static const String bookings = '/orders';
  static const String packageDetail = 'catalog/:serviceId';
  static const String dateSlot = 'date-slot';
  static const String reviewPayment = 'review';
  static const String confirmation = 'confirmation';

  // --- Gallery sub-pages ---
  static const String imageAnnotation = ':projectId/annotate/:photoId';

  // --- Studio chat ---
  static const String studioChat = '/chat/:orderId';

  // --- Order-specific gallery (non-shell, back button) ---
  static const String orderGallery = '/orders/:orderId/gallery';

  // --- Non-shell deep links ---
  static const String documents = '/documents';
  static const String notifications = '/notifications';
  static const String invoiceDetail = '/financial/invoice/:invoiceId';
  static const String feedback = '/feedback';
}
