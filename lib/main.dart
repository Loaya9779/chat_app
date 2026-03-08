import 'package:flutter/material.dart';
import 'package:scholar_chat/view/pages/chat_page.dart';
import 'package:scholar_chat/view/pages/login_page.dart';
import 'package:scholar_chat/view/pages/register_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ScholarChat());
}

class ScholarChat extends StatelessWidget {
  const ScholarChat({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        LoginPage.pageID: (context) => LoginPage(),
        RegisterPage.pageID: (context) => RegisterPage(),
        ChatPage.pageID: (context) => ChatPage(),
      },
      initialRoute: LoginPage.pageID,
    );
  }
}
