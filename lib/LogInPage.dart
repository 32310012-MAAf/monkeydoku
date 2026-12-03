import 'package:flutter/material.dart';
import 'home.dart';

class LogInPage extends StatelessWidget {
  const LogInPage({super.key});

void openGuestModeGame(BuildContext context){
    Navigator.pushReplacement
    (context,MaterialPageRoute(
      builder: (_) => const HomePage()),
      );
}
// future we add a normal login function aswell as a regester function
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('MonkeyDoku!', style: TextStyle(fontSize: 30)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => openGuestModeGame(context),
             child: const Text("LogIn as Guest")),
        ],),)
    );
  }
}