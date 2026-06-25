import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gctl_apps/app/bootstrap/app_bootstrap.dart';
import 'package:gctl_apps/app/gctl_app.dart';

Future<void> main() async {
  await AppBootstrap.init();
  runApp(const ProviderScope(child: GctlApp()));
}
