import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/auth/presentation/pages/otp_verification_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/booking/presentation/pages/service_catalog_page.dart';
import '../../features/booking/presentation/pages/package_detail_page.dart';
import '../../features/booking/presentation/pages/date_slot_selection_page.dart';
import '../../features/booking/presentation/pages/booking_review_payment_page.dart';
import '../../features/booking/presentation/pages/booking_confirmation_page.dart';
import '../../features/projects/presentation/pages/my_projects_page.dart';
import '../../features/projects/presentation/pages/project_status_detail_page.dart';
import '../../features/gallery/presentation/pages/gallery_proofing_page.dart';
import '../../features/gallery/presentation/pages/image_annotation_page.dart';
import '../../features/profile/presentation/pages/client_profile_page.dart';
import '../../features/documents/presentation/pages/documents_vault_page.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/financial/presentation/pages/invoice_payment_detail_page.dart';
import 'main_shell.dart';
import 'route_names.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: RouteNames.login,
    redirect: (context, state) {
      final isLoggedIn = authState.isAuthenticated;
      final loc = state.uri.toString();
      final isAuthRoute = loc.startsWith('/login') ||
          loc.startsWith('/sign-up') ||
          loc.startsWith('/otp-verification') ||
          loc.startsWith('/forgot-password');

      if (!isLoggedIn && !isAuthRoute) return RouteNames.login;
      if (isLoggedIn && isAuthRoute) return RouteNames.home;
      return null;
    },
    routes: [
      // --- Auth ---
      GoRoute(
        path: RouteNames.login,
        builder: (ctx, _) => const LoginPage(),
      ),
      GoRoute(
        path: RouteNames.signUp,
        builder: (ctx, _) => const SignUpPage(),
      ),
      GoRoute(
        path: RouteNames.otpVerification,
        builder: (_, state) => OtpVerificationPage(
          phone: state.uri.queryParameters['phone'] ?? '',
        ),
      ),
      GoRoute(
        path: RouteNames.forgotPassword,
        builder: (ctx, _) => const ForgotPasswordPage(),
      ),

      // --- Shell (bottom nav) ---
      ShellRoute(
        builder: (context, _, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: RouteNames.home,
            builder: (ctx, _) => const HomePage(),
          ),
          GoRoute(
            path: RouteNames.bookings,
            builder: (ctx, _) => const ServiceCatalogPage(),
            routes: [
              GoRoute(
                path: RouteNames.packageDetail,
                builder: (_, state) => PackageDetailPage(
                  serviceId: state.pathParameters['serviceId'] ?? '',
                ),
              ),
              GoRoute(
                path: RouteNames.dateSlot,
                builder: (ctx, _) => const DateSlotSelectionPage(),
              ),
              GoRoute(
                path: RouteNames.reviewPayment,
                builder: (ctx, _) => const BookingReviewPaymentPage(),
              ),
              GoRoute(
                path: RouteNames.confirmation,
                builder: (ctx, _) => const BookingConfirmationPage(),
              ),
            ],
          ),
          GoRoute(
            path: RouteNames.projects,
            builder: (ctx, _) => const MyProjectsPage(),
            routes: [
              GoRoute(
                path: RouteNames.projectDetail,
                builder: (_, state) => ProjectStatusDetailPage(
                  projectId: state.pathParameters['projectId'] ?? '',
                ),
              ),
            ],
          ),
          GoRoute(
            path: RouteNames.gallery,
            builder: (ctx, _) => const GalleryProofingPage(),
            routes: [
              GoRoute(
                path: RouteNames.imageAnnotation,
                builder: (_, state) => ImageAnnotationPage(
                  projectId: state.pathParameters['projectId'] ?? '',
                  photoId: state.pathParameters['photoId'] ?? '',
                ),
              ),
            ],
          ),
          GoRoute(
            path: RouteNames.profile,
            builder: (ctx, _) => const ClientProfilePage(),
          ),
        ],
      ),

      // --- Non-shell deep links ---
      GoRoute(
        path: RouteNames.documents,
        builder: (ctx, _) => const DocumentsVaultPage(),
      ),
      GoRoute(
        path: RouteNames.notifications,
        builder: (ctx, _) => const NotificationsPage(),
      ),
      GoRoute(
        path: '/financial/invoice/:invoiceId',
        builder: (_, state) => InvoicePaymentDetailPage(
          invoiceId: state.pathParameters['invoiceId'] ?? '',
        ),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
});
