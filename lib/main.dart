import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'core/app/app.dart';
import 'core/common_ui/commonStrings.dart';
import 'core/fixtures/routes.dart';
import 'core/network_utility/api_hitter.dart';
import 'core/network_utility/controller/network_controller.dart';
import 'core/utils/localString.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';

late final FlutterLocalization localization;

Future<void> main() async {
  localization = FlutterLocalization.instance;

  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await GetStorage.init();
  ApiHitter.shared.changeTimeoutTime(timeoutMinutes: 30);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  Get.put(NetworkController());
  localization.init(
    mapLocales: [
      MapLocale('en', LocalString().keys),
      MapLocale('mr', LocalString().keys),
    ],
    initLanguageCode: 'en',
  );
  runApp(const AppContainer(child: MyApp()));
  // runApp(
  //   DevicePreview(
  //     enabled: !kReleaseMode, // Enable only in debug mode
  //     builder: (context) => AppContainer(child: MyApp()), // Wrap your app here
  //   ),
  // );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return GetMaterialApp(
            title: 'WildLife App',
            translations: LocalString(),
            locale: const Locale('en', 'US'),
            debugShowCheckedModeBanner: false,
            supportedLocales: localization.supportedLocales,
            localizationsDelegates: localization.localizationsDelegates,
            themeMode: ThemeMode.dark,
            getPages: AppPages(),
            initialRoute: Routes.INITIAL,
            theme: ThemeData(
              primarySwatch: Colors.lightGreen,
              textTheme: AppContainer.of(context).textTheme,
              fontFamily: CommonStrings.sfProFont,
            ),
          );
        });
  }
}
