import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/screens/login_screen.dart';

import 'core/theme/app_theme.dart';
import 'core/di/injection_container.dart' as di;
import 'features/intro/presentation/screens/splash_screen.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<AuthBloc>()),
      ],
      child: MaterialApp(
        navigatorKey: di.sl<GlobalKey<NavigatorState>>(),
        title: 'SmartLedger.AI',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routes: {
          '/login': (context) => const LoginScreen(),
          // Add other named routes here if needed for navigation from DioClient
        },
        home: const SplashScreen(),
      ),
    );
  }
}
