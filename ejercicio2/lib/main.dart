import 'package:flutter/material.dart';

// Constante de conversión, definida a nivel global o como static const.
const double conversionFactor = 3.785;

void main() {
  runApp(const LitrosAGalonesApp());
}

class LitrosAGalonesApp extends StatelessWidget {
  const LitrosAGalonesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Conversor de Pago',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const ConversorPage(),
    );
  }
}

class ConversorPage extends StatefulWidget {
  const ConversorPage({super.key});

  @override
  State<ConversorPage> createState() => _ConversorPageState();
}

class _ConversorPageState extends State<ConversorPage> {
  // Controlador para la entrada de texto de los litros
  final TextEditingController _litrosController = TextEditingController();
  String _resultado = "Ingrese la producción en litros.";

  void _convertirLitrosAGalones() {
    double? litros = double.tryParse(_litrosController.text);

    if (litros == null || litros <= 0) {
      setState(() {
        _resultado = "❌ Por favor, ingrese una cantidad válida y positiva de litros.";
      });
      return;
    }

    // Proceso de conversión: Galones = Litros / 3.785
    double galones = litros / conversionFactor;

    // Actualización del estado para mostrar el resultado en la UI
    setState(() {
      _resultado = '''
      ✅ Resultado de la Producción:
      
      Litros Producidos: ${litros.toStringAsFixed(2)} L
      
      --------------------------------
      
      Cantidad de Pago (Galones): ${galones.toStringAsFixed(3)} Galones
      ''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 2: Pago Litros a Galones')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Convertidor de Litros (Producción) a Galones (Pago)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _litrosController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Cantidad de Litros Producidos',
                border: OutlineInputBorder(),
                suffixText: 'Litros',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _convertirLitrosAGalones,
              icon: const Icon(Icons.calculate),
              label: const Text('CALCULAR GALONES 🐮'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            const SizedBox(height: 30),
            // Panel de resultados
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  _resultado,
                  style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}