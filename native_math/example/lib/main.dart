import 'package:flutter/material.dart';

import 'package:native_math/native_math.dart' as native_math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late int sumResult;
  late int multiplyResult;

  @override
  void initState() {
    super.initState();
    sumResult = native_math.sum(1, 2);
    multiplyResult = native_math.multiply(3, 4);
  }

  @override
  Widget build(BuildContext context) {
    const textStyle = TextStyle(fontSize: 25);
    const spacerSmall = SizedBox(height: 10);
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Native Packages')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('sum(1, 2) = $sumResult', style: textStyle),
              spacerSmall,
              Text('multiply(3, 4) = $multiplyResult', style: textStyle),
            ],
          ),
        ),
      ),
    );
  }
}
