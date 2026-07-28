import 'package:flutter_simple_blog/views/app_scaffold.dart';
import 'package:flutter_simple_blog/views/auth/auth_page.dart';
import 'package:flutter_simple_blog/views/auth/login_form.dart';
import 'package:flutter_simple_blog/views/auth/register_form.dart';
import 'package:flutter_simple_blog/views/home_page.dart';
import 'package:flutter_simple_blog/views/posts/create_post_page.dart';
import 'package:flutter_simple_blog/views/posts/post_page.dart';
import 'package:flutter_simple_blog/views/profile_page.dart';
import 'package:go_router/go_router.dart';

/// The MainRouter contains all the routes used by the app.
class MainRouter {
  final GoRouter _router = GoRouter(
    initialLocation: '/',

    routes: [
      ShellRoute(
        routes: [
          GoRoute(
            path: '/',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const HomePage()),
          ),
          GoRoute(
            path: '/create-post',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const CreatePostPage(),
            ),
          ),
          GoRoute(
            path: '/profile',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ProfilePage(),
            ),
          ),
        ],
        builder: (context, state, child) => AppScaffold(child: child),
      ),
      ShellRoute(
        routes: [
          GoRoute(
            path: '/login',
            builder: (context, state) => const LoginForm(),
          ),
          GoRoute(
            path: '/signup',
            builder: (context, state) => const RegisterForm(),
          ),
        ],
        builder: (context, state, child) => AuthPage(child: child),
      ),
      GoRoute(
        path: '/posts/:id',
        builder: (context, state) =>
            PostPage(postId: int.parse(state.pathParameters['id']!)),
      ),
    ],
  );

  GoRouter get router => _router;
}
