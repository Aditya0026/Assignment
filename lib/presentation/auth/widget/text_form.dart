import 'package:findoc/core/services/size_service/size_service.dart';
import 'package:findoc/core/services/validation_service/validation_service.dart';
import 'package:findoc/model/login.dart';
import 'package:findoc/presentation/home/screen/home.dart';
import 'package:flutter/material.dart';

class TextForm extends StatefulWidget {
  const TextForm({super.key});
  @override
  State<TextForm> createState() => _TextFormState();
}

class _TextFormState extends State<TextForm> {
  final formKey = GlobalKey<FormState>();
  bool hidePassword = true;
  Login credentials = Login(email: "", password: "");

  void onSubmit() {
    final isValid = formKey.currentState!.validate();
    if (!isValid) return;
    formKey.currentState!.save();
    Navigator.of(context).pushReplacementNamed(Home.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: SizeService.width(context) * 0.0300,
      ),
      child: Form(
        key: formKey,
        child: Column(
          spacing: 15,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              validator: (value) {
                final info = ValidationService.validateEmail(value);
                if (info != null) {
                  return info;
                }
                return null;
              },
              decoration: InputDecoration(
                hintText: "Email",
                border: _outlineInputBorder(Colors.grey),
                enabledBorder: _outlineInputBorder(Colors.grey),
                focusedBorder: _outlineInputBorder(Colors.black),
                errorBorder: _outlineInputBorder(Colors.red),
                focusedErrorBorder: _outlineInputBorder(Colors.red),
              ),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              onSaved: (value) {
                credentials.email = value!.trim();
              },
            ),

            TextFormField(
              validator: (value) {
                final info = ValidationService.validatePassword(value);
                if (info != null) {
                  return info;
                }
                return null;
              },
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                  icon: Icon(
                    hidePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
                hintText: "Password",
                border: _outlineInputBorder(Colors.grey),
                enabledBorder: _outlineInputBorder(Colors.grey),
                focusedBorder: _outlineInputBorder(Colors.black),
                errorBorder: _outlineInputBorder(Colors.red),
                focusedErrorBorder: _outlineInputBorder(Colors.red),
              ),
              obscureText: hidePassword,
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.done,
              onSaved: (value) {
                credentials.password = value!.trim();
              },
            ),

            ElevatedButton(
              onPressed: () async {
                onSubmit();
              },
              child: Text(
                "Submit",
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

OutlineInputBorder _outlineInputBorder(Color color) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(color: color, width: 1.5),
  );
}
