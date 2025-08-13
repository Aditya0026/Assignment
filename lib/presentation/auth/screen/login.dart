import 'package:findoc/core/services/size_service/size_service.dart';
import 'package:findoc/presentation/auth/widget/text_form.dart';
import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});
  @override
  Widget build(BuildContext context) {
    final height = SizeService.height(context);
    final width = SizeService.width(context);
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: height * 0.105),
          AnimatedContainer(
            duration: Duration(milliseconds: 250),
            height:
                MediaQuery.of(context).viewInsets.bottom > 0
                    ? height * 0.170
                    : height * 0.265,
            child: SizedBox(
              width: width * 0.600,
              height: height * 0.265,
              child: Image.asset("assets/findoclogo.png"),
            ),
          ),
          Text(
            "Welcome to Findoc",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          TextForm(),
        ],
      ),
    );
  }
}
