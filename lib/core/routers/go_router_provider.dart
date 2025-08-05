import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rasa_app/core/routers/router_name.dart';
import 'package:rasa_app/presentation/forgot_password/pages/forgot_password_page.dart';
import 'package:rasa_app/presentation/forgot_password/pages/reset_password_page.dart';
import 'package:rasa_app/presentation/konsulen/pages/chat_room_konsulen_page.dart';
import 'package:rasa_app/presentation/konsulen/pages/konsulen_page.dart';
import 'package:rasa_app/presentation/login/pages/login_page.dart';
import 'package:rasa_app/presentation/main/pages/main_page.dart';
import 'package:rasa_app/presentation/onboading/pages/onboarding1_page.dart';
import 'package:rasa_app/presentation/onboading/pages/onboarding2_page.dart';
import 'package:rasa_app/presentation/onboading/pages/onboarding3_page.dart';
import 'package:rasa_app/presentation/onboading/pages/welcome_page.dart';
import 'package:rasa_app/presentation/profile/pages/profile_ahli/edit_profile_ahli_page.dart';
import 'package:rasa_app/presentation/profile/pages/profile_teman/edit_profile_teman_page.dart';
import 'package:rasa_app/presentation/profile/pages/profile_ahli/profile_ahli_page.dart';
import 'package:rasa_app/presentation/profile/pages/profile_user/profile_user_page.dart';
import 'package:rasa_app/presentation/profile/pages/profile_teman/profile_teman_page.dart';
import 'package:rasa_app/presentation/register/pages/choose_role_page.dart';
import 'package:rasa_app/presentation/register/pages/register_page.dart';
import 'package:rasa_app/presentation/user/pages/cari_ahli_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'go_router_provider.g.dart';

@Riverpod(keepAlive: true)
Raw<GoRouter> router(RouterRef ref) {
  return GoRouter(
    initialLocation: '/login',
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: '/onboarding1',
        name: RouteName.onboarding1,
        builder: (context, state) => const Onboarding1Page(),
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Onboarding1Page(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0); // Mulai dari kanan
            const end = Offset.zero; // Akhirnya di tengah
            const curve = Curves.easeInOut;

            var tween =
                Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            var offsetAnimation = animation.drive(tween);

            return SlideTransition(position: offsetAnimation, child: child);
          },
        ),
      ),
      GoRoute(
        path: '/onboarding2',
        name: RouteName.onboarding2,
        builder: (context, state) => const Onboarding2Page(),
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Onboarding2Page(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0); // Mulai dari kanan
            const end = Offset.zero; // Akhirnya di tengah
            const curve = Curves.easeInOut;

            var tween =
                Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            var offsetAnimation = animation.drive(tween);

            return SlideTransition(position: offsetAnimation, child: child);
          },
        ),
      ),
      GoRoute(
        path: '/onboarding3',
        name: RouteName.onboarding3,
        builder: (context, state) => const Onboarding3Page(),
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Onboarding3Page(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0); // Mulai dari kanan
            const end = Offset.zero; // Akhirnya di tengah
            const curve = Curves.easeInOut;

            var tween =
                Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            var offsetAnimation = animation.drive(tween);

            return SlideTransition(position: offsetAnimation, child: child);
          },
        ),
      ),
      GoRoute(
        path: '/welcome',
        name: RouteName.welcome,
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        path: '/login',
        name: RouteName.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        name: RouteName.register,
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/chooseRole',
        name: RouteName.chooseRole,
        builder: (context, state) => ChooseRolePage(),
      ),
      GoRoute(
        path: '/forgotPassword',
        name: RouteName.forgotPassword,
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/resetPassword',
        name: RouteName.resetPassword,
        builder: (context, state) => const ResetPasswordPage(),
      ),
      GoRoute(
        path: '/main',
        name: RouteName.main,
        builder: (context, state) => const MainPage(),
      ),
      GoRoute(
        path: '/cariAhli',
        name: RouteName.cariAhli,
        builder: (context, state) => const CariAhliPage(),
      ),
      GoRoute(
        path: '/profileAhli',
        name: RouteName.profileAhli,
        builder: (context, state) => const ProfileAhliPage(),
      ),
      GoRoute(
        path: '/editProfileAhli',
        name: RouteName.editProfileAhli,
        builder: (context, state) => const EditProfileAhliPage(),
      ),
      GoRoute(
        path: '/profileUser',
        name: RouteName.profileUser,
        builder: (context, state) => const ProfileUserPage(),
      ),
      GoRoute(
        path: '/profileTeman',
        name: RouteName.profileTeman,
        builder: (context, state) => const ProfileTemanPage(),
      ),
      GoRoute(
        path: '/editProfileTeman',
        name: RouteName.editProfileTeman,
        builder: (context, state) => EditProfileTemanPage(),
      ),
      GoRoute(
        path: '/konsulen',
        name: RouteName.konsulen,
        builder: (context, state) => KonsulenPage(),
      ),
      GoRoute(
        path: '/chatRoomKonsulen',
        name: RouteName.chatRoomKonsulen,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final name = extra['name'] as String?;
          final chatRoomId = extra['chatRoomId'] as String;
          return ChatRoomKonsulenPage(
            name: name ?? '',
            chatRoomId: chatRoomId,
          );
        },
      ),
    ],
  );
}
