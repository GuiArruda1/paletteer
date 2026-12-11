import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'router.dart';
import 'theme.dart';

class PaletteerApp extends ConsumerWidget {
  const PaletteerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Paletteer',
      debugShowCheckedModeBanner: false,
      theme: PaletteerTheme.light,
      darkTheme: PaletteerTheme.dark,
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}
