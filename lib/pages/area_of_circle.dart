import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class AreaOfCircle extends StatefulWidget {
  const AreaOfCircle({super.key});

  @override
  State<AreaOfCircle> createState() => _AreaOfCircleState();
}

class _AreaOfCircleState extends State<AreaOfCircle> {
  String _result = 'Enter a radius to calculate the area.';

  void _calculateArea(String value) {
    final radius = double.tryParse(value);

    setState(() {
      if (value.trim().isEmpty) {
        _result = 'Enter a radius to calculate the area.';
      } else if (radius == null || radius < 0) {
        _result = 'Enter a valid non-negative radius.';
      } else {
        _result = 'Area: ${(math.pi * radius * radius).toStringAsFixed(2)}';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Radius',
                border: OutlineInputBorder(),
              ),
              onChanged: _calculateArea,
            ),
            const SizedBox(height: 20),
            Text(
              _result,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }
}
