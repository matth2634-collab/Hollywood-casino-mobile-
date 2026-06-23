import 'package:go_router/go_router.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/auth/age_verification_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/contests/contests_list_screen.dart';
import '../screens/draft/player_search_screen.dart';
import '../screens/wallet/wallet_screen.dart';
import '../screens/wallet/deposit_screen.dart';
import '../screens/wallet/withdrawal_screen.dart';
import '../screens/profile/profile_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/verify-age',
        name: 'verify-age',
        builder: (context, state) => const AgeVerificationScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/contests',
        name: 'contests',
        builder: (context, state) => const ContestsListScreen(),
      ),
      GoRoute(
        path: '/pick-players',
        name: 'pick-players',
        builder: (context, state) => const PlayerSearchScreen(),
      ),
      GoRoute(
        path: '/wallet',
        name: 'wallet',
        builder: (context, state) => const WalletScreen(),
      ),
      GoRoute(
        path: '/deposit',
        name: 'deposit',
        builder: (context, state) => const DepositScreen(),
      ),
      GoRoute(
        path: '/withdraw',
        name: 'withdraw',
        builder: (context, state) => const WithdrawalScreen(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
}
