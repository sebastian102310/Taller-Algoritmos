import 'package:flutter/material.dart';

void main() {
  runApp(const PresupuestoBanquetesApp());
}

class PresupuestoBanquetesApp extends StatelessWidget {
  const PresupuestoBanquetesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Presupuesto Banquetes',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const PresupuestoPage(),
    );
  }
}

class PresupuestoPage extends StatefulWidget {
  const PresupuestoPage({super.key});

  @override
  State<PresupuestoPage> createState() => _PresupuestoPageState();
}

class _PresupuestoPageState extends State<PresupuestoPage> {
  // Constantes de precios
  static const double PRECIO_BASE = 95.00;
  static const double PRECIO_INTERMEDIO = 85.00;
  static const double PRECIO_MAYORISTA = 75.00;

  // Controladores para la entrada de texto
  final TextEditingController _personasController = TextEditingController();

  // Variables de salida
  String _resultado = "Ingrese el número de personas para calcular el presupuesto.";

  void _calcularPresupuesto() {
    int? personas = int.tryParse(_personasController.text);

    // 1. Validación de entrada
    if (personas == null || personas <= 0) {
      setState(() {
        _resultado = "❌ Por favor, ingrese un número de personas válido (> 0).";
      });
      return;
    }

    double costoPorPlatillo;
    double presupuestoTotal;

    // 2. Lógica de Decisión (Estructura IF-ELSE IF)
    // Evaluamos del caso más estricto al más general o viceversa.
    // Aquí evaluamos del grupo más grande al más pequeño.
    if (personas > 300) {
      // Regla 1: Más de 300 personas
      costoPorPlatillo = PRECIO_MAYORISTA; // $75.00
    } else if (personas > 200) {
      // Regla 2: Mayor a 200 pero menor o igual a 300
      costoPorPlatillo = PRECIO_INTERMEDIO; // $85.00
    } else {
      // Regla 3: 200 personas o menos
      costoPorPlatillo = PRECIO_BASE; // $95.00
    }

    // 3. Cálculo del Presupuesto Total
    presupuestoTotal = personas * costoPorPlatillo;

    // 4. Actualización del resultado en la UI
    setState(() {
      _resultado = '''
      ✅ Presupuesto Calculado:
      
      👥 Número de Personas: $personas
      🏷️ Costo por Platillo Aplicado: \$${costoPorPlatillo.toStringAsFixed(2)}
      ----------------------------------
      
      💵 Presupuesto Total: \$${presupuestoTotal.toStringAsFixed(2)}
      ''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 4: Presupuesto para Banquetes')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'La Langosta Ahumada - Cotizador de Eventos',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _personasController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número de Personas Invitadas',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.people),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _calcularPresupuesto,
              icon: const Icon(Icons.attach_money),
              label: const Text('GENERAR PRESUPUESTO'),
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