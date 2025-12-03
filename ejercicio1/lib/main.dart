import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MiCalculadoraLoca());
}

class MiCalculadoraLoca extends StatelessWidget {
  const MiCalculadoraLoca({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Área',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CalculadoraPage(),
    );
  }
}

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  // Controladores para leer lo que escribes
  final TextEditingController _rController = TextEditingController();
  final TextEditingController _hController = TextEditingController();

  String _resultado = "Aquí saldrá el resultado 🐶";

  void _calcularArea() {
    // 1. Convertimos el texto a números
    double? r = double.tryParse(_rController.text);
    double? h = double.tryParse(_hController.text);

    if (r == null || h == null) {
      setState(() {
        _resultado = "❌ Por favor ingresa números válidos.";
      });
      return;
    }

    if (h <= r) {
      setState(() {
        _resultado =
            "⚠️ Error: La hipotenusa (H) debe ser mayor que el radio (R).";
      });
      return;
    }

    // 2. La matemática (igual que antes)
    double alturaTriangulo = sqrt(pow(h, 2) - pow(r, 2));
    double areaTriangulos = r * alturaTriangulo;
    double areaSemicirculo = (pi * pow(r, 2)) / 2;
    double areaTotal = areaTriangulos + areaSemicirculo;

    // 3. Mostramos el resultado
    setState(() {
      _resultado =
          '''
      ✅ Cálculo Exitoso:
      
      📐 Altura Triángulo: ${alturaTriangulo.toStringAsFixed(2)}
      🔺 Área Triángulos: ${areaTriangulos.toStringAsFixed(2)}
      🌗 Área Semicírculo: ${areaSemicirculo.toStringAsFixed(2)}
      
      🔥 ÁREA TOTAL: ${areaTotal.toStringAsFixed(2)}
      ''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 1 - Calculadora de Área')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              'Ingresa los datos de la Figura',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _rController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Valor de R (Radio/Cateto)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _hController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Valor de H (Hipotenusa)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calcularArea,
              child: const Text('CALCULAR ÁREA 🚀'),
            ),
            const SizedBox(height: 30),
            Text(
              _resultado,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
