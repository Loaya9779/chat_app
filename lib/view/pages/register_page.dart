import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/helper/show_snak_bar.dart';
import 'package:scholar_chat/view/pages/login_page.dart';
import 'package:scholar_chat/view/widgets/custom_button.dart';
import 'package:scholar_chat/view/widgets/custom_textform_field.dart';
import 'package:scholar_chat/view/widgets/image_text_start.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  static const String pageID = "registerPage";

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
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
                      "SignUP",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                CustomTextFormField(
                  onChanged: (data) {
                    email = data;
                  },
                  hintText: "Email",
                ),
                SizedBox(height: 10),
                CustomTextFormField(
                  onChanged: (data) => password = data,
                  hintText: "Password",
                ),
                SizedBox(height: 10),
                CustomButton(
                  ontab: () async {
                    if (formKey.currentState!.validate()) {
                      isLoading = true;
                      setState(() {});
                      try {
                        await createUser();
                        isLoading = false;
                        showSnakBar(context, "User Created Successfully");
                      } on FirebaseAuthException catch (e) {
                        if (e.code == "weak-password") {
                          showSnakBar(context, "weak-password");
                        } else if (e.code == "email-already-in-use") {
                          showSnakBar(context, "email already used");
                        }
                      } catch (e) {
                        showSnakBar(context, "there was an error");
                      }
                    }
                  },
                  buttontext: "Sign Up",
                ),
                SizedBox(height: 10),
                GestureDetector(
                  onTap: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    LoginPage.pageID,
                    (route) => false,
                  ),
                  child: Center(
                    child: Text(
                      "Already have an account? Login",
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

  Future<void> createUser() async {
    // ignore: unused_local_variable
    UserCredential user = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email!, password: password!);
  }
}
