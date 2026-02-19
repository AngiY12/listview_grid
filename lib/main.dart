import 'package:flutter/material.dart';
import 'views/inicio.dart';
import 'views/listado.dart';
import 'views/cuadrilla.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tarea2 - List y Grid',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Tarea II - ListView y GridView'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _formularioSeleccionado = 0;

  static const List<Widget> _contenidos = [
    inicio(),
    Listado(),
    Cuadrilla(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _contenidos[_formularioSeleccionado],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Listado'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Cuadrícula'),
        ],
        currentIndex: _formularioSeleccionado,
        selectedItemColor: const Color.fromARGB(255, 214, 140, 198),
        onTap: (index) {
          setState(() {
            _formularioSeleccionado = index;
          });
        },
      ),
    );
  }
}
