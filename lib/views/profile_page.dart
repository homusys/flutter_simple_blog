import 'package:flutter/material.dart';
import 'package:flutter_simple_blog/viewmodels/users_viewmodel.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget displayBody(UsersViewmodel vm) {
    if (vm.authService.isLoggedIn) {
      return SingleChildScrollView(child: UserProfileBody(vm: vm));
    }
    return GuestProfileBody(vm: vm);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UsersViewmodel>(
      builder: (context, value, child) => displayBody(value),
    );
  }
}

class GuestProfileBody extends StatelessWidget {
  const GuestProfileBody({super.key, required this.vm});

  final UsersViewmodel vm;

  // void gotoAuthPage(BuildContext context, AuthFormType authFormType) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => AuthPage(authFormType: authFormType),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ProfilePhoto(),
          Text('Guest'),

          /// LOGIN
          TextButton(
            onPressed: () => context.push('/login'),
            child: Text('Login'),
          ),

          /// SIGNUP
          TextButton(
            onPressed: () => context.push('/signup'),
            child: Text('Signup'),
          ),
        ],
      ),
    );
  }
}

// class AuthScaffold extends StatelessWidget {
//   const AuthScaffold({super.key, required String forom});

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }

// class AuthenticationForm extends StatelessWidget {
//   const AuthenticationForm({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }

class UserProfileBody extends StatelessWidget {
  const UserProfileBody({super.key, required this.vm});

  final UsersViewmodel vm;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            ProfilePhoto(),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vm.authService.currentUser!.email.toString(),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                Text('0 POSTS'),
              ],
            ),
          ],
        ),
        SizedBox(height: 20),
        TextButton(
          onPressed: () {
            vm.logoutUser().then((value) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Logged out successfully')),
                );
              }
            });
          },
          child: Text('Logout'),
        ),
      ],
    );
  }
}

class ProfilePhoto extends StatefulWidget {
  const ProfilePhoto({super.key});

  @override
  State<ProfilePhoto> createState() => ProfilePhotoState();
}

class ProfilePhotoState extends State<ProfilePhoto> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: SizedBox(
        width: 120,
        height: 120,
        child: CircleAvatar(
          foregroundImage: AssetImage('assets/images/portrait.png'),
          backgroundImage: AssetImage('assets/images/portrait.png'),
        ),
      ),
    );
  }
}
