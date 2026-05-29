import 'lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = AppBlocObserver();

  await initializeDependencies();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider.value(value: GetIt.instance.get<AuthNavigationCubit>()),
      ],
      child: const Application(),
    ),
  );
}
