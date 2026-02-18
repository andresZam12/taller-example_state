import 'package:flutter/material.dart';

void main() {
  runApp(const ExampleStadeApp());
}

class ExampleStadeApp extends StatelessWidget {
  const ExampleStadeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Contador Inteligente',
      home: const CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {

  int counter = 0;

  String getMessage() {
    if (counter == 0) {
      return "Lugar vacío";
    } else if (counter <= 5) {
      return "Pocas personas";
    } else if (counter <= 15) {
      return "Lugar lleno";
    } else {
      return "Capacidad máxima";
    }
  }

  void increase() {
    setState(() {
      counter++;
    });
  }

  void decrease() {
    setState(() {
      if (counter > 0) counter--;
    });
  }

  void reset() {
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contador Inteligente"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Personas:",
              style: TextStyle(fontSize: 25),
            ),

            Text(
              "$counter",
              style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Text(
              getMessage(),
              style: const TextStyle(fontSize: 22, color: Colors.blue),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: decrease,
                  child: const Text("-"),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: increase,
                  child: const Text("+"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: reset,
              child: const Text("Reiniciar"),
            )
          ],
        ),
      ),
    );
  }
}
