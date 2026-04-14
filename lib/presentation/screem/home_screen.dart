import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<int> onColorChange; // 👈 agregado

  const HomeScreen({
    super.key,
    required this.onColorChange, // 👈 agregado
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;

  void _reset() {
    setState(() => counter = 0);
  }

  void _increment() {
    setState(() => counter++);
  }

  void _decrement() {
    if (counter > 0) {
      setState(() => counter--);
    }
  }

  void _showMessage() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Botón de salir presionado')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JG'),
        leading: const Icon(Icons.home),
        actions: [
          IconButton(onPressed: _showMessage, icon: const Icon(Icons.logout)),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$counter',
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Text(
              'Click${counter == 1 ? '' : 's'}',
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            const Text('Cambiar color:'),

            Wrap(
              spacing: 10,
              children: List.generate(5, (index) {
                return ElevatedButton(
                  onPressed: () => widget.onColorChange(index),
                  child: Text('Color $index'),
                );
              }),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _CustomButton(
            heroTag: "reset",
            icon: Icons.refresh,
            tooltip: "Resetear contador",
            onPressed: _reset,
          ),
          const SizedBox(height: 10),
          _CustomButton(
            heroTag: "sum",
            icon: Icons.plus_one,
            tooltip: "Aumentar contador",
            onPressed: _increment,
          ),
          const SizedBox(height: 10),
          _CustomButton(
            heroTag: "rest",
            icon: Icons.exposure_minus_1_rounded,
            tooltip: "Disminuir contador",
            onPressed: _decrement,
          ),
        ],
      ),
    );
  }
}

// Widget personalizado
class _CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final String heroTag;
  final String tooltip;

  const _CustomButton({
    required this.icon,
    required this.onPressed,
    required this.heroTag,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      heroTag: heroTag,
      onPressed: onPressed,
      tooltip: tooltip,
      child: Icon(icon),
    );
  }
}
