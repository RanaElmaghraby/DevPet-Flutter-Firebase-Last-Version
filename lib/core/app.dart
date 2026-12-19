import 'package:material_ui/material_ui.dart';

import 'router.dart';
import 'theme/app_theme.dart';

class DevPetApp extends StatelessWidget {
  const DevPetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'DevPet',
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
    );
  }
}