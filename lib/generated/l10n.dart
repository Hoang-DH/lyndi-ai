// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Hello World`
  String get hello_world {
    return Intl.message('Hello World', name: 'hello_world', desc: '', args: []);
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Home Page`
  String get home_page {
    return Intl.message('Home Page', name: 'home_page', desc: '', args: []);
  }

  /// `Something went wrong`
  String get server_error {
    return Intl.message(
      'Something went wrong',
      name: 'server_error',
      desc: '',
      args: [],
    );
  }

  /// `No data`
  String get no_data {
    return Intl.message('No data', name: 'no_data', desc: '', args: []);
  }

  /// `Lyndi AI`
  String get home_title {
    return Intl.message('Lyndi AI', name: 'home_title', desc: '', args: []);
  }

  /// `AI Prompt`
  String get home_tab_ai_prompt {
    return Intl.message(
      'AI Prompt',
      name: 'home_tab_ai_prompt',
      desc: '',
      args: [],
    );
  }

  /// `Expand`
  String get home_tab_expand {
    return Intl.message('Expand', name: 'home_tab_expand', desc: '', args: []);
  }

  /// `Remove`
  String get home_tab_remove {
    return Intl.message('Remove', name: 'home_tab_remove', desc: '', args: []);
  }

  /// `More`
  String get home_tab_more {
    return Intl.message('More', name: 'home_tab_more', desc: '', args: []);
  }

  /// `Less`
  String get home_tab_less {
    return Intl.message('Less', name: 'home_tab_less', desc: '', args: []);
  }

  /// `Enhance`
  String get home_tab_enhance {
    return Intl.message(
      'Enhance',
      name: 'home_tab_enhance',
      desc: '',
      args: [],
    );
  }

  /// `Retake`
  String get home_tab_retake {
    return Intl.message('Retake', name: 'home_tab_retake', desc: '', args: []);
  }

  /// `AI Background`
  String get home_tab_ai_background {
    return Intl.message(
      'AI Background',
      name: 'home_tab_ai_background',
      desc: '',
      args: [],
    );
  }

  /// `More`
  String get home_section_more {
    return Intl.message('More', name: 'home_section_more', desc: '', args: []);
  }

  /// `Home`
  String get nav_home {
    return Intl.message('Home', name: 'nav_home', desc: '', args: []);
  }

  /// `Video Gen`
  String get nav_video_gen {
    return Intl.message('Video Gen', name: 'nav_video_gen', desc: '', args: []);
  }

  /// `Gallery`
  String get nav_gallery {
    return Intl.message('Gallery', name: 'nav_gallery', desc: '', args: []);
  }

  /// `AI Prompt`
  String get nav_ai_prompt {
    return Intl.message('AI Prompt', name: 'nav_ai_prompt', desc: '', args: []);
  }

  /// `List`
  String get style_list_title {
    return Intl.message('List', name: 'style_list_title', desc: '', args: []);
  }

  /// `Choose Style`
  String get style_detail_choose {
    return Intl.message(
      'Choose Style',
      name: 'style_detail_choose',
      desc: '',
      args: [],
    );
  }

  /// `Select photo`
  String get select_photo_title {
    return Intl.message(
      'Select photo',
      name: 'select_photo_title',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get select_photo_next {
    return Intl.message('Next', name: 'select_photo_next', desc: '', args: []);
  }

  /// `All albums`
  String get select_photo_all_albums {
    return Intl.message(
      'All albums',
      name: 'select_photo_all_albums',
      desc: '',
      args: [],
    );
  }

  /// `Recent`
  String get select_photo_recent {
    return Intl.message(
      'Recent',
      name: 'select_photo_recent',
      desc: '',
      args: [],
    );
  }

  /// `Portrait`
  String get select_photo_portrait {
    return Intl.message(
      'Portrait',
      name: 'select_photo_portrait',
      desc: '',
      args: [],
    );
  }

  /// `Recent Photos from Album`
  String get select_photo_recent_album {
    return Intl.message(
      'Recent Photos from Album',
      name: 'select_photo_recent_album',
      desc: '',
      args: [],
    );
  }

  /// `Crop`
  String get crop_photo_title {
    return Intl.message('Crop', name: 'crop_photo_title', desc: '', args: []);
  }

  /// `Select the area scale`
  String get crop_photo_select_scale {
    return Intl.message(
      'Select the area scale',
      name: 'crop_photo_select_scale',
      desc: '',
      args: [],
    );
  }

  /// `Generate`
  String get crop_photo_generate {
    return Intl.message(
      'Generate',
      name: 'crop_photo_generate',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get crop_photo_success_title {
    return Intl.message(
      'Success',
      name: 'crop_photo_success_title',
      desc: '',
      args: [],
    );
  }

  /// `Photo generated successfully!`
  String get crop_photo_success_message {
    return Intl.message(
      'Photo generated successfully!',
      name: 'crop_photo_success_message',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[Locale.fromSubtags(languageCode: 'en')];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
