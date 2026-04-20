import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<Home> {
  bool check = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: AnimatedCrossFade(
                firstChild: Container(
                  height: 200 ,
                  color: Colors.deepOrange,
                  child: Center(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() { 
                          check = false; // ✅ change state to trigger animation
                        });
                      },
                      child: Text("Press me"),
                    ),
                  ),
                ),
                secondChild: Center(
                  child: Text(
                    "Great",
                    style: TextStyle(fontSize: 59),
                  ),
                ),
                crossFadeState: check
                    ? CrossFadeState.showFirst
                    : CrossFadeState.showSecond,
                duration: Duration(seconds: 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}