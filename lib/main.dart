import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Acelerometro',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: Acelerometro(),
      debugShowCheckedModeBanner: false,
      // showSemanticsDebugger: true,
    );
  }
}

class Acelerometro extends StatefulWidget {
  const Acelerometro({super.key});

  @override
  State<Acelerometro> createState() => _AcelerometroState();
}

class _AcelerometroState extends State<Acelerometro> {
  double x = 0.0;
  double y = 0.0;
  double z = 0.0;

  String orientation = "Sin movimiento";

  @override
  void initState() {
    super.initState();
    accelerometerEventStream().listen((AccelerometerEvent event) {
      setState(() {
        x = event.x;
        y = event.y;
        z = event.z;
        orientation = detectarOrientacion(x, y);
      });
    });
  }

  String detectarOrientacion(double x, double y) {
    if (x > 4) {
      return "Inclinación a la izquierda";
    } else if (x < -4) {
      return "Inclinación a la derecha";
    } else if (y > 4) {
      return "Inclinación hacia arriba";
    } else if (y < -4) {
      return "Inclinación hacia abajo";
    } else {
      return "Sin movimiento";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Acelerometro"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Eje X: ${x.toStringAsFixed(2)}"),
            Text("Eje Y: ${y.toStringAsFixed(2)}"),
            Text("Eje Z: ${z.toStringAsFixed(2)}"),
            SizedBox(height: 10),
            Text("Orientacion:"),
            Text(
              orientation,
              style: TextStyle(
                fontSize: 18,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
