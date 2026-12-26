import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  String _firstNumber = '';
  String _secondNumber = '';
  String _result = 'Enter two numbers and choose an operation.';

  void _calculate(String operation) {
    final first = double.tryParse(_firstNumber);
    final second = double.tryParse(_secondNumber);

    setState(() {
      if (first == null || second == null) {
        _result = 'Enter two valid numbers.';
      } else if (operation == '/' && second == 0) {
        _result = 'Cannot divide by zero.';
      } else if (operation == '+') {
        _result = 'Result: ${(first + second).toStringAsFixed(2)}';
      } else if (operation == '-') {
        _result = 'Result: ${(first - second).toStringAsFixed(2)}';
      } else if (operation == '*') {
        _result = 'Result: ${(first * second).toStringAsFixed(2)}';
      } else {
        _result = 'Result: ${(first / second).toStringAsFixed(2)}';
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
                labelText: 'First number',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => _firstNumber = value,
            ),
            const SizedBox(height: 12),
            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Second number',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => _secondNumber = value,
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              children: [
                for (final operation in ['+', '-', '*', '/'])
                  ElevatedButton(
                    onPressed: () => _calculate(operation),
                    child: Text(operation),
                  ),
              ],
            ),
            const SizedBox(height: 16),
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
