import 'package:go_router/go_router.dart';
import '../../features/auth/otp_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/jobs/jobs_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
    GoRoute(
      path: '/otp',
      builder: (context, state) {
        final phone = state.extra as String;
        return OtpScreen(phone: phone);
      },
    ),
    GoRoute(path: '/jobs', builder: (context, state) => const JobsScreen()),
  ],
);
