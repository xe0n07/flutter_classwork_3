import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  String _principal = '';
  String _rate = '';
  String _time = '';
  String _result = 'Enter the values to calculate simple interest.';

  void _calculateInterest() {
    final principal = double.tryParse(_principal);
    final rate = double.tryParse(_rate);
    final time = double.tryParse(_time);

    setState(() {
      if (principal == null || rate == null || time == null) {
        _result = 'Enter valid numbers for all fields.';
      } else {
        final interest = principal * rate * time / 100;
        _result = 'Simple interest: ${interest.toStringAsFixed(2)}';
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
                labelText: 'Principal',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => _principal = value,
            ),
            const SizedBox(height: 12),
            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Rate (%)',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => _rate = value,
            ),
            const SizedBox(height: 12),
            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Time (years)',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => _time = value,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculateInterest,
              child: const Text('Calculate'),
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
