import 'dart:async';
import 'package:vnasa/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class SplashPage extends StatefulWidget {
  final InitializeApp initializeApp;

  const SplashPage(this.initializeApp, {super.key});
}

abstract class SplashPageState<W extends SplashPage> extends State<W> {
  @override
  Future<void> didChangeDependencies() async {
    super.didChangeDependencies();
    // Requirement: show 2s of splash screen
    await Future.delayed(const Duration(seconds: 2));
    // ignore: use_build_context_synchronously
    widget.initializeApp(context).then((state) {
      if (mounted) {
        context.read<AuthNavigationCubit>().setState(state);
      }
    });
  }
}
