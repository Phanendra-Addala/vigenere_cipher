import 'package:flutter/material.dart';

void encryption() {
  EncryptionPage();
}

class EncryptionPage extends StatefulWidget {
  const EncryptionPage({super.key});

  @override
  State<EncryptionPage> createState() => _EncryptionPageState();
}

class _EncryptionPageState extends State<EncryptionPage> {
  String _encryptedvalue = '';
  String key = '';
  String text = '';
  final TextEditingController _plainvalue = TextEditingController();
  final TextEditingController _keyvalue = TextEditingController();

  void _encrypt() {
    setState(() {
      key = _keyvalue.text.toUpperCase();
      text = _plainvalue.text;
      int keyIndex = 0;

      for (int i = 0; i < text.length; i++) {
        String char = text[i];
        if (RegExp(r'[A-Za-z]').hasMatch(char)) {
          bool isUpper = char == char.toUpperCase();
          int base = isUpper ? 'A'.codeUnitAt(0) : 'a'.codeUnitAt(0);
          int charCode = char.codeUnitAt(0) - base;
          int keyCode =
              key[keyIndex % key.length].codeUnitAt(0) - 'A'.codeUnitAt(0);
          int newCharCode = (charCode + keyCode) % 26 + base;
          _encryptedvalue += String.fromCharCode(newCharCode);
          keyIndex++;
        } else {
          _encryptedvalue += char;
        }
      }
    });
  }

  void _reload() {
    setState(() {
      _plainvalue.text = "";
      _keyvalue.text = "";
      _encryptedvalue = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        title: Text('Vignere Cipher'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Encrypt your text with \n Vigenere Cipher Encryption',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                controller: _plainvalue,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: "Enter plain text here",
                  prefixIcon: Icon(Icons.insert_comment),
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
                'Encrypted Text:\n $_encryptedvalue',
                textAlign: TextAlign.center,
                selectionColor: Colors.blueAccent,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextButton(
                onPressed: _encrypt,
                // tooltip: 'Encrypt',
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    const Color.fromARGB(255, 104, 255, 34),
                  ),
                  fixedSize: WidgetStatePropertyAll(Size(150, 50)),
                ),
                child: Text("Encrypt", style: TextStyle(fontSize: 20)),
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
