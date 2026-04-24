import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ping_me/core/auth/auth_notifier.dart';
import 'package:ping_me/core/routes/app_router.dart';
import 'package:ping_me/features/home/repository/home_repository.dart';
import 'package:ping_me/features/login/bloc/login_bloc.dart';
import 'package:ping_me/features/login/repository/login_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final AuthNotifier authNotifier = AuthNotifier();

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter(authNotifier);

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => LoginRepository()),
        RepositoryProvider(create: (_) => HomeRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                LoginBloc(repository: context.read<LoginRepository>()),
          ),
        ],
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: appRouter.router,
        ),
      ),
    );
  }
}
