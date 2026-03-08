import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/helper/show_snak_bar.dart';
import 'package:scholar_chat/view/pages/chat_page.dart';
import 'package:scholar_chat/view/pages/register_page.dart';
import 'package:scholar_chat/view/widgets/custom_button.dart';
import 'package:scholar_chat/view/widgets/custom_textform_field.dart';
import 'package:scholar_chat/view/widgets/image_text_start.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  static const String pageID = "loginPage";

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? email;
  String? password;
  bool isLoading = false;
  GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ImageTextStart(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "LogIN",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ],
                ),

                SizedBox(height: 10),
                CustomTextFormField(
                  hintText: "Email",
                  onChanged: (data) {
                    email = data;
                  },
                ),
                SizedBox(height: 10),
                CustomTextFormField(
                  hintText: "Password",
                  onChanged: (data) {
                    password = data;
                  },
                ),
                SizedBox(height: 10),
                CustomButton(
                  ontab: () async {
                    if (formKey.currentState!.validate()) {
                      setState(() {
                        isLoading = true;
                      });

                      try {
                        await userLogin();
                        if (!mounted) return;
                        Navigator.pushNamed(context, ChatPage.pageID);
                      } on FirebaseAuthException catch (e) {
                        if (!mounted) return;
                        if (e.code == "user-not-found") {
                          showSnakBar(context, "User not found");
                        } else if (e.code == "wrong-password") {
                          showSnakBar(context, "Wrong password");
                        }
                      } catch (e) {
                        if (!mounted) return;

                        showSnakBar(context, "There was an error");
                      }

                      if (!mounted) return;

                      setState(() {
                        isLoading = false;
                      });
                    }
                  },
                  buttontext: "Login",
                ),
                SizedBox(height: 10),
                GestureDetector(
                  onTap: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    RegisterPage.pageID,
                    (route) => false,
                  ),
                  child: Center(
                    child: Text(
                      "don't have an account? Sign Up",
                      style: TextStyle(color: Colors.blue, fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> userLogin() async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email!,
      password: password!,
    );
  }
}
