import 'package:flutter/material.dart';
import 'hello_world.dart';
import 'column_widget.dart';
import 'row_widget.dart';
import 'stateless_stateful.dart';
import 'produk_form.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modul 1 Flutter',
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas Modul 1')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Hello World'),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const HelloWorld()));
            },
          ),
          ListTile(
            title: const Text('Widget Column'),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ColumnWidget()));
            },
          ),
          ListTile(
            title: const Text('Widget Row'),
            onTap: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const RowWidget()));
            },
          ),
          ListTile(
            title: const Text('Stateless & Stateful Widget'),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const StatefulVsStateless()));
            },
          ),
          ListTile(
            title: const Text('Form Produk'),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ProdukForm()));
            },
          ),
        ],
      ),
    );
  }
}
