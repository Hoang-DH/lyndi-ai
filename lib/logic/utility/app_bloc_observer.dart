import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer' as developer;

class AppBlocObserver extends BlocObserver {
  @override
  void onChange(BlocBase bloc, Change change) {
    developer.log('$bloc $change', name: 'BlocObserver OnChange');
    super.onChange(bloc, change);
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    // Using addError() to create error
    developer.log('$bloc $error $stackTrace', name: 'BlocObserver onError');
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onCreate(BlocBase bloc) {
    developer.log('$bloc', name: 'BlocObserver OnCreate');
    super.onCreate(bloc);
  }

  @override
  void onClose(BlocBase bloc) {
    developer.log('$bloc', name: 'BlocObserver OnClose');
    super.onClose(bloc);
  }
}
