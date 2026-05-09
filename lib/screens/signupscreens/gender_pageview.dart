import 'package:flutter/material.dart';
import 'package:oneupiq/screens/signupscreens/gender.dart';

class PageViewExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageView(
      children: [
        WhoUsingScreen(),
        // Add more pages as needed
      ],
    );
  }
}
