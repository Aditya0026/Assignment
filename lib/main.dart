import 'package:findoc/bloc/bloc/image_data_bloc.dart';
import 'package:findoc/const/const.dart';
import 'package:findoc/core/routes/route_table.dart';
import 'package:findoc/core/services/size_service/size_service.dart';
import 'package:findoc/core/theme/button_theme.dart';
import 'package:findoc/core/theme/text_theme.dart';
import 'package:findoc/network/network_provide.dart';
import 'package:findoc/presentation/auth/screen/login.dart';
import 'package:findoc/repository/image_data_repo/image_data_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final size = SizeService.height(context);
    return BlocProvider(
      create:
          (context) => ImageDataBloc(
            ImageDataRepo(
              networkProvide: NetworkProvide(apiEndPoint: apiEndPoint),
            ),
          ),
      child: MaterialApp(
        title: "FinDoc",
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          textTheme: textTheme(size),
          elevatedButtonTheme: elevatedButtonTheme(size),
        ),

        home: Login(),
        routes: routes,
      ),
    );
  }
}
