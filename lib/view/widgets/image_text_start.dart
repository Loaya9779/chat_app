import 'package:flutter/material.dart';

class ImageTextStart extends StatelessWidget {
  const ImageTextStart({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/images/scholar.png'),
        const Text(
          "Scolar Chat",
          style: TextStyle(
            fontSize: 32,
            fontFamily: 'Pacifico',
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
