import 'package:flutter/material.dart';

void main() {
  runApp(const DescuentoTrajesApp());
}

class DescuentoTrajesApp extends StatelessWidget {
  const DescuentoTrajesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Descuento',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const DescuentoPage(),
    );
  }
}

class DescuentoPage extends StatefulWidget {
  const DescuentoPage({super.key});

  @override
  State<DescuentoPage> createState() => _DescuentoPageState();
}

class _DescuentoPageState extends State<DescuentoPage> {
  // Constante para el umbral de precio
  static const double PRICE_THRESHOLD = 2500.00;

  // Controladores para la entrada de texto
  final TextEditingController _precioController = TextEditingController();

  // Variables de salida
  String _resultado = "Ingrese el precio del traje para calcular el descuento.";

  void _calcularDescuento() {
    double? precioOriginal = double.tryParse(_precioController.text);

    // 1. Validación de entrada
    if (precioOriginal == null || precioOriginal <= 0) {
      setState(() {
        _resultado = "❌ Por favor, ingrese un precio válido y positivo.";
      });
      return;
    }

    // Variables de cálculo
    double tasaDescuento; // 0.15 o 0.08
    double montoDescuento;
    double precioFinal;

    // 2. Lógica de Decisión (Estructura IF/ELSE)
    // Precio superior a $2500.00 (mayor estricto)
    if (precioOriginal > PRICE_THRESHOLD) {
      tasaDescuento = 0.15; // 15%
    } else {
      // Precio menor o igual a $2500.00
      tasaDescuento = 0.08; // 8%
    }

    // 3. Cálculos finales
    montoDescuento = precioOriginal * tasaDescuento;
    precioFinal = precioOriginal - montoDescuento;

    // 4. Actualización del resultado en la UI (setState)
    setState(() {
      _resultado =
          '''
      ✅ Resumen de la Compra:
      
      💰 Precio Original: \$${precioOriginal.toStringAsFixed(2)}
      🎁 Tasa de Descuento Aplicada: ${(tasaDescuento * 100).toStringAsFixed(0)}%
      ---------------------------------
      💸 Monto del Descuento: \$${montoDescuento.toStringAsFixed(2)}
      
      ⭐ Precio Final a Pagar: \$${precioFinal.toStringAsFixed(2)}
      ''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 3: Descuento en Trajes')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Almacenes "El harapiento distinguido" - Promoción',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _precioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Precio Original del Traje (\$)',
                border: OutlineInputBorder(),
                prefixText: '\$',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _calcularDescuento,
              icon: const Icon(Icons.percent),
              label: const Text('CALCULAR PRECIO FINAL'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            const SizedBox(height: 30),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  _resultado,
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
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
