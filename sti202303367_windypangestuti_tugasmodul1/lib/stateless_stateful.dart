import 'package:flutter/material.dart';

class StatefulVsStateless extends StatefulWidget {
  const StatefulVsStateless({super.key});

  @override
  State<StatefulVsStateless> createState() => _StatefulVsStatelessState();
}

class _StatefulVsStatelessState extends State<StatefulVsStateless> {
  int _counter = 0;

  void _tambah() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateful & Stateless Widget')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Contoh StatefulWidget', style: TextStyle(fontSize: 18)),
            Text('$_counter', style: const TextStyle(fontSize: 36)),
            ElevatedButton(onPressed: _tambah, child: const Text('Tambah')),
          ],
        ),
      ),
    );
  }
}
