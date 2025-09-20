import 'package:flutter/material.dart';
import 'package:test_valuenotifier/bottom_bar.dart';

class MyScreen extends StatelessWidget {
  MyScreen({super.key});

  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue),
      body: Column(
        children: [
          SizedBox(height: 16),
          Text('Widget 1', style: TextStyle(fontSize: 24, color: Colors.blue)),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: textEditingController,
              decoration: InputDecoration(
                hintText: 'Enter Value Here',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {

              BottomBar.enteredValue.value = textEditingController.text;


            },
            child: Text('Send Data to Another Widget'),
          ),
          Spacer(),
          Divider(),
          BottomBar(),
        ],
      ),
    );
  }
}
