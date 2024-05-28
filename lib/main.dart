import 'package:dasboard_varny/Core/helper/shared_pref_services.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesServices.init();

  SystemChrome.setPreferredOrientations(<DeviceOrientation>[
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) async {
    runApp(
        MultiBlocProvider(
          providers: [
            BlocProvider (create: (BuildContext context) => UserCubit(),),
            BlocProvider (create: (BuildContext context) => BasicCubit(),),
            BlocProvider (create: (BuildContext context) => AccountsCubit(),),
          ],
          child: const MyApp(),));
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Dasboard Virny',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: ColorData.primaryColor,
        appBarTheme: AppBarTheme(
          backgroundColor: ColorData.primaryColor,
          elevation: 0.0,
          centerTitle: false,
          foregroundColor: ColorData.whiteColor,
        ),
        scaffoldBackgroundColor: ColorData.gray4Color,
      ),
      routerConfig: AppRouter.router,
    );
  }
}

