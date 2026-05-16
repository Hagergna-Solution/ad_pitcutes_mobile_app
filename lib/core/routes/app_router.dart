import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/chat/presentation/pages/studio_chat_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/onboarding/providers/onboarding_provider.dart';
import '../../features/guest/presentation/pages/guest_home_page.dart';
import '../../features/guest/presentation/pages/service_portfolio_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/projects/presentation/pages/my_projects_page.dart';
import '../../features/projects/presentation/pages/project_status_detail_page.dart';
import '../../features/gallery/presentation/pages/gallery_proofing_page.dart';
import '../../features/gallery/presentation/pages/image_annotation_page.dart';
import '../../features/profile/presentation/pages/client_profile_page.dart';
import '../../features/documents/presentation/pages/documents_vault_page.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/financial/presentation/pages/invoice_payment_detail_page.dart';
import '../../features/payment/presentation/pages/payment_gate_page.dart';
import '../../features/feedback/presentation/pages/order_feedback_page.dart';
import '../../features/auth/presentation/pages/set_password_page.dart';
import '../../features/agreement/presentation/pages/service_agreement_page.dart';
import '../../features/addons/presentation/pages/request_addon_page.dart';
import '../../features/portfolio/presentation/pages/portfolio_page.dart';
import 'main_shell.dart';
import 'route_names.dart';

class _RouterNotifier extends ChangeNotifier {
  final Ref _ref;
  _RouterNotifier(this._ref) {
    _ref.listen(authProvider, (_, _) => notifyListeners());
    _ref.listen(onboardingProvider, (_, _) => notifyListeners());
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final notifier = _RouterNotifier(ref);

  return GoRouter(
    initialLocation: RouteNames.splash,
    refreshListenable: notifier,
    redirect: (context, state) {
      final authState = ref.read(authProvider);
      final hasSeenOnboarding = ref.read(onboardingProvider);
      final isLoggedIn = authState.isAuthenticated;
      final loc = state.uri.toString();

      // Splash is always allowed — never redirect away from it
      if (loc == RouteNames.splash) return null;

      // First-launch: redirect to onboarding before anything else
      if (!hasSeenOnboarding && loc != RouteNames.onboarding) {
        return RouteNames.onboarding;
      }

      // Authenticated users hitting auth screens or guest home → send to portal
      if (isLoggedIn &&
          (loc == '/login' ||
              loc == '/forgot-password' ||
              loc == RouteNames.guestHome)) {
        return RouteNames.portfolio;
      }

      // Unauthenticated users hitting protected shell routes → send to guest home
      final isShellRoute =
          loc.startsWith('/home') ||
          loc.startsWith('/portfolio') ||
          loc.startsWith('/orders') ||
          loc.startsWith('/gallery') ||
          loc.startsWith('/support') ||
          loc.startsWith('/documents') ||
          loc.startsWith('/notifications') ||
          loc.startsWith('/financial') ||
          loc.startsWith('/feedback');

      if (!isLoggedIn && isShellRoute) return RouteNames.guestHome;

      return null;
    },
    routes: [
      // ── Splash (entry point) ──────────────────────────────────────────────
      GoRoute(path: RouteNames.splash, builder: (ctx, _) => const SplashPage()),

      // ── Onboarding (first launch only) ───────────────────────────────────
      GoRoute(
        path: RouteNames.onboarding,
        builder: (ctx, _) => const OnboardingPage(),
      ),

      // ── Public (no auth) ──────────────────────────────────────────────────
      GoRoute(
        path: RouteNames.guestHome,
        builder: (ctx, _) => const GuestHomePage(),
      ),
      GoRoute(
        path: RouteNames.servicePortfolio,
        builder: (_, state) => ServicePortfolioPage(
          serviceId: state.pathParameters['serviceId'] ?? '',
        ),
      ),

      // ── Auth ──────────────────────────────────────────────────────────────
      GoRoute(path: RouteNames.login, builder: (ctx, _) => const LoginPage()),
      GoRoute(
        path: RouteNames.forgotPassword,
        builder: (ctx, _) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: RouteNames.setPassword,
        builder: (ctx, _) => const SetPasswordPage(),
      ),

      // ── Post-auth onboarding ─────────────────────────────────────────────
      GoRoute(
        path: RouteNames.agreement,
        builder: (ctx, _) => const ServiceAgreementPage(),
      ),

      // ── Add-ons ──────────────────────────────────────────────────────────
      GoRoute(
        path: RouteNames.addOn,
        builder: (ctx, _) => const RequestAddonPage(),
      ),

      // ── Payment gate (post first-login, outside shell) ────────────────────
      GoRoute(
        path: RouteNames.paymentGate,
        builder: (ctx, _) => const PaymentGatePage(),
      ),

      // ── Shell (bottom nav — authenticated) ────────────────────────────────
      ShellRoute(
        builder: (context, _, child) => MainShell(child: child),
        routes: [
          // Client portal dashboard
          GoRoute(path: RouteNames.home, builder: (ctx, _) => const HomePage()),
          // Multi-service portfolio inside the authenticated shell
          GoRoute(
            path: RouteNames.portfolio,
            builder: (ctx, _) => const PortfolioPage(),
          ),
          GoRoute(
            path: RouteNames.orders,
            builder: (ctx, _) => const MyProjectsPage(),
            routes: [
              GoRoute(
                path: RouteNames.orderDetail,
                builder: (_, state) => ProjectStatusDetailPage(
                  projectId: state.pathParameters['orderId'] ?? '',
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
            path: RouteNames.support,
            builder: (ctx, _) => const ClientProfilePage(),
          ),
        ],
      ),

      // ── Studio chat ───────────────────────────────────────────────────────
      GoRoute(
        path: RouteNames.studioChat,
        builder: (_, state) =>
            StudioChatPage(orderId: state.pathParameters['orderId'] ?? ''),
      ),

      // ── Order-specific gallery (non-shell deep link) ──────────────────────
      GoRoute(
        path: RouteNames.orderGallery,
        builder: (_, state) =>
            GalleryProofingPage(orderId: state.pathParameters['orderId']),
      ),

      // ── Non-shell deep links ──────────────────────────────────────────────
      GoRoute(
        path: RouteNames.feedback,
        builder: (_, state) => OrderFeedbackPage(
          orderId: state.uri.queryParameters['orderId'] ?? '',
        ),
      ),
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
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
});
