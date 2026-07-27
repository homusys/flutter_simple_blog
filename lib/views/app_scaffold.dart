import 'package:flutter/material.dart';
import 'package:flutter_simple_blog/viewmodels/users_viewmodel.dart';
import 'package:flutter_simple_blog/views/home_page.dart';
import 'package:flutter_simple_blog/views/posts/create_post_page.dart';
import 'package:flutter_simple_blog/views/profile_page.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AppScaffold extends StatefulWidget {
  final Widget child;

  const AppScaffold({super.key, required this.child});

  @override
  State<AppScaffold> createState() => AppScaffoldState();
}

class AppScaffoldState extends State<AppScaffold> {
  final pageMap = {
    "home": HomePage(),
    "post": CreatePostPage(),
    "profile": ProfilePage(),
  };

  /// Used to change the scaffold title.
  final appBarPageLabels = <String>[
    "Simple Blog App",
    "Create new post",
    "Profile",
  ];

  int currentPageIndex = 0;

  void updatePageIndex(int index) {
    setState(() {
      currentPageIndex = index;
    });
  }

  Widget? updatePage(int index) {
    switch (index) {
      case 1:
        return pageMap["post"];
      case 2:
        return pageMap["profile"];
      default:
        return pageMap["home"];
    }
  }

  void _onDestinationSelected(BuildContext context, int index) {
    List<String> pages = ['/', '/create-post', '/profile'];
    context.go(pages[index]);
  }

  Widget showUserAvatar(bool isLogged) {
    if (currentPageIndex == 2) {
      return SizedBox.shrink();
    }
    if (isLogged) {
      /// TODO: Replace with user's profile image if there is any
      return CircleAvatar();
    }
    return CircleAvatar(
      foregroundImage: AssetImage('assets/images/portrait.png'),
      backgroundImage: AssetImage('assets/images/portrait.png'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UsersViewmodel>(
      builder: (context, vm, child) => Scaffold(
        appBar: AppBar(
          title: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 500),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Expanded(child: showUserAvatar(vm.authService.isLoggedIn)),
                Spacer(),
                Text(
                  appBarPageLabels[vm.currentPageIndex],
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Spacer(),
              ],
            ),
          ),
          centerTitle: true,
        ),
        body: Align(
          alignment: AlignmentGeometry.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: widget.child,
          ),
        ),
        bottomNavigationBar: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: NavigationBar(
            selectedIndex: vm.currentPageIndex,
            onDestinationSelected: (index) {
              vm.updatePageIndex(index);
              _onDestinationSelected(context, index);
            },
            destinations: <NavigationDestination>[
              NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.add), label: 'New Post'),
              NavigationDestination(
                icon: Icon(Icons.account_circle),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
