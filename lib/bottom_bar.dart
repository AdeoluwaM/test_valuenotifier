import 'package:flutter/material.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  static ValueNotifier<String> enteredValue = ValueNotifier('');

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      child: Column(
        children: [
          SizedBox(height: 16),
          Text('Widget 2', style: TextStyle(fontSize: 24, color: Colors.blue)),
          SizedBox(height: 32),
          Text('Entered in Widget 1 Value'),
          ValueListenableBuilder(valueListenable: enteredValue, builder: (BuildContext context, String newValue, child) {
            return Text(
              newValue,
              style: TextStyle(fontSize: 24, color: Colors.blue),
            );
          }),

        ],
      ),
    );
  }
}
