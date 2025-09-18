import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Aplikasi utama
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contoh Column, Row, Stack, Stateful & Stateless',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

// Halaman utama (Stateful)
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _tambahAngka() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Column + Row + Stack + Stateful")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Column tambahan
            Column(
              children: const [
                Text('Ini adalah widget pertama'),
                Text('Ini adalah widget kedua'),
                Text('Ini adalah widget ketiga'),
              ],
            ),

            const SizedBox(height: 20),

            // Row dengan Expanded
            Row(
              children: <Widget>[
                Expanded(child: Container(height: 50, color: Colors.red)),
                Container(width: 100, height: 50, color: Colors.blue),
              ],
            ),

            const SizedBox(height: 20),

            // Row dengan Flexible
            Row(
              children: <Widget>[
                Flexible(
                  flex: 2,
                  child: Container(height: 50, color: Colors.red),
                ),
                Flexible(
                  flex: 1,
                  child: Container(height: 50, color: Colors.blue),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Stack tambahan
            Stack(
              children: <Widget>[
                Container(width: 200, height: 200, color: Colors.blue),
                Positioned(
                  top: 50,
                  left: 50,
                  child: Container(width: 100, height: 100, color: Colors.red),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const MyStatelessWidget(), // widget statis
            const SizedBox(height: 20),

            MyStatefulWidget(angka: _counter), // widget dinamis
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _tambahAngka,
              child: const Text("Tambah Angka"),
            ),
          ],
        ),
      ),
    );
  }
}

// Contoh StatelessWidget
class MyStatelessWidget extends StatelessWidget {
  const MyStatelessWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Saya Stateless (tetap sama)",
      style: TextStyle(fontSize: 18),
    );
  }
}

// Contoh StatefulWidget
class MyStatefulWidget extends StatefulWidget {
  final int angka;

  const MyStatefulWidget({super.key, required this.angka});

  @override
  State<MyStatefulWidget> createState() => _MyStatefulWidgetState();
}

class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  @override
  Widget build(BuildContext context) {
    return Text(
      "Saya Stateful, angka = ${widget.angka}",
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}
