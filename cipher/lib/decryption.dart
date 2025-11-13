import 'package:flutter/material.dart';

void encryption() {
  DecryptionPage();
}

class DecryptionPage extends StatefulWidget {
  const DecryptionPage({super.key});

  @override
  State<DecryptionPage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<DecryptionPage> {
  String _decryptedvalue = '';
  String key = '';
  String cipher = '';
  final TextEditingController _ciphervalue = TextEditingController();
  final TextEditingController _keyvalue = TextEditingController();

  void _decrypt() {
    setState(() {
      key = _keyvalue.text.toUpperCase();
      cipher = _ciphervalue.text;
      key = key.toUpperCase();
      int keyIndex = 0;

      for (int i = 0; i < cipher.length; i++) {
        String char = cipher[i];
        if (RegExp(r'[A-Za-z]').hasMatch(char)) {
          bool isUpper = char == char.toUpperCase();
          int base = isUpper ? 'A'.codeUnitAt(0) : 'a'.codeUnitAt(0);
          int charCode = char.codeUnitAt(0) - base;
          int keyCode =
              key[keyIndex % key.length].codeUnitAt(0) - 'A'.codeUnitAt(0);
          int newCharCode = (charCode - keyCode + 26) % 26 + base;
          _decryptedvalue += String.fromCharCode(newCharCode);
          keyIndex++;
        } else {
          _decryptedvalue += char;
        }
      }
    });
  }

  void _reload() {
    setState(() {
      _ciphervalue.text = "";
      _keyvalue.text = "";
      _decryptedvalue = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Vignere Cipher'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Decrypt your cipher with \n Vigenere Cipher Decryption',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                controller: _ciphervalue,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: "Enter cipher text here",
                  prefixIcon: Icon(Icons.password),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      width: 2.0,
                      style: BorderStyle.solid,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                controller: _keyvalue,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: "Enter key here",
                  prefixIcon: Icon(Icons.key),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      width: 2.0,
                      style: BorderStyle.solid,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Decrypted Text:\n$_decryptedvalue',
                textAlign: TextAlign.center,
                selectionColor: Colors.blueAccent,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextButton(
                onPressed: _decrypt,
                // tooltip: 'Encrypt',
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    const Color.fromARGB(255, 244, 154, 19),
                  ),
                  fixedSize: WidgetStatePropertyAll(Size(150, 50)),
                ),
                child: Text(
                  "Decrypt",
                  style: TextStyle(fontSize: 20, color: Colors.black),
                ),
                // style: ButtonStyle(),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _reload,
        tooltip: 'Refresh Page',
        child: const Icon(Icons.redo),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
