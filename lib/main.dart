import 'package:flutter/material.dart';
import 'package:flutter_simple_blog/routers/router.dart';
import 'package:flutter_simple_blog/viewmodels/home_viewmodel.dart';
import 'package:flutter_simple_blog/viewmodels/users_viewmodel.dart';
import 'package:flutter_simple_blog/theme/main_app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://wgwdehciypbjpesrmlui.supabase.co',
    publishableKey: 'sb_publishable_fh9vaOsuX8sRyBihL0J9kA_DeRhlYWj',
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UsersViewmodel()),

        /// The home's viewmodel provider is moved to the top in order
        /// to avoid race conditions with the widget creation. When
        /// calling the notifyListeners() while creating the HomePage,
        /// the app tends to crash. I think this is because when we
        /// recreate the HomePage, A new instance of the viewmodel is
        /// being created too while the old viewmodel is still running
        /// its async function. then, when the old async method invokes
        /// the notifyListeners() while the new home is being rebuilt,
        /// an exception is being raised.
        ///
        ChangeNotifierProvider(create: (context) => HomeViewmodel()),
      ],
      child: MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  /// Media Breakpoints
  static const double phoneWidth = 425.0;
  static const double tabletWidth = 768.0;
  static const double laptopWidth = 1024.0;

  final MainRouter _mainRouter = MainRouter();
  final MainAppTheme mainAppTheme = MainAppTheme();

  MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    MaterialApp app = MaterialApp.router(
      routerConfig: _mainRouter.router,
      debugShowCheckedModeBanner: false,
      theme: mainAppTheme.getMainTheme(),
    );

    return app;
  }
}
