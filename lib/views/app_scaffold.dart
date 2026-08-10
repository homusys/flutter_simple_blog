import 'package:flutter/material.dart';
import 'package:flutter_simple_blog/viewmodels/users_viewmodel.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AppScaffold extends StatefulWidget {
  final Widget child;

  const AppScaffold({super.key, required this.child});

  @override
  State<AppScaffold> createState() => AppScaffoldState();
}

class AppScaffoldState extends State<AppScaffold> {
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
                  vm.currentPageTitle(
                    vm.pageIndexOf(GoRouterState.of(context).uri.path),
                  ),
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
            selectedIndex: vm.pageIndexOf(GoRouterState.of(context).uri.path),
            onDestinationSelected: (index) {
              // vm.updatePageIndex(index);
              context.go(vm.toSelectedDestination(index));
            },
            destinations: vm.getDestinations(),
          ),
        ),
      ),
    );
  }
}
