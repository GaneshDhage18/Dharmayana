import 'package:dharmayana/core/const/router.dart';
import 'package:dharmayana/features/auth/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const Dharmayana());
}

class Dharmayana extends StatelessWidget {
  const Dharmayana({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(440, 956),
      builder: (context, child) => MultiBlocProvider(
        providers: [BlocProvider(create: (_) => AuthBloc())],
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: router,
        ),
      ),
    );
  }
}
