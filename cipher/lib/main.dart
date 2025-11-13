// import 'dart:math';
import 'package:cipher/decryption.dart';
import 'package:cipher/encryption.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// void encryption() {
//   MyHomePage();
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Vignere Cipher', style: TextStyle(fontSize: 30)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Vigenere Cipher',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 65),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DecryptionPage(),
                    ),
                  );
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    const Color.fromARGB(255, 255, 82, 34),
                  ),
                  fixedSize: WidgetStatePropertyAll(Size(300, 150)),
                ),
                child: Text(
                  "Decrypt",
                  style: TextStyle(fontSize: 50, color: Colors.black),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EncryptionPage(),
                    ),
                  );
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    const Color.fromARGB(255, 104, 255, 34),
                  ),
                  fixedSize: WidgetStatePropertyAll(Size(300, 150)),
                ),
                child: Text("Encrypt", style: TextStyle(fontSize: 50)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
