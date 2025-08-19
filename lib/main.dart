import 'package:supercode_demo/utils/color.dart' show AppColors;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:supercode_demo/views/splash_page.dart';

import 'controllers/initial_binding.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: (GetPlatform.isIOS)
          ? Brightness.dark
          : Brightness.light,
    ),
  );
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await GetStorage.init();

  // await dotenv.load(fileName: ".env.dev");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);

        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: GetMaterialApp(
        title: 'My Flyn',
        localizationsDelegates: const [DefaultMaterialLocalizations.delegate],
        supportedLocales: const [Locale('en'), Locale('km')],
        initialBinding: InitialBinding(),
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            brightness: Brightness.light,
          ),

          hintColor: Colors.grey[400],
          appBarTheme: const AppBarTheme(centerTitle: true),
          iconTheme: IconThemeData(color: AppColors.primary),
          navigationBarTheme: NavigationBarThemeData(
            // indicatorColor: AppColors.lightYellow,
            iconTheme: WidgetStateProperty.all(
              IconThemeData(color: AppColors.primary),
            ),
          ),
        ),

        home: const SplashScreen(),
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
            child: child ?? Container(),
          );
        },
      ),
    );
  }
}
