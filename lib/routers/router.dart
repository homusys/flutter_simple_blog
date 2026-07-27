import 'package:flutter_simple_blog/views/app_scaffold.dart';
import 'package:flutter_simple_blog/views/home_page.dart';
import 'package:flutter_simple_blog/views/posts/create_post_page.dart';
import 'package:flutter_simple_blog/views/posts/post_page.dart';
import 'package:flutter_simple_blog/views/profile_page.dart';
import 'package:go_router/go_router.dart';

class MainRouter {
  final GoRouter _router = GoRouter(
    initialLocation: '/',

    routes: [
      ShellRoute(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const HomePage()),
          GoRoute(
            path: '/create-post',
            builder: (context, state) => const CreatePostPage(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfilePage(),
          ),
        ],
        builder: (context, state, child) => AppScaffold(child: child),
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
