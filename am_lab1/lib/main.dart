import 'package:flutter/material.dart';

void main() {
  runApp(const TempConverterApp());
}

class TempConverterApp extends StatelessWidget {
  const TempConverterApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Conversie Temperatură',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        ),
        home: const TempConverterHome(),
      );
    }
  }

class TempConverterHome extends StatefulWidget {
  const TempConverterHome({super.key});

  @override
  State<TempConverterHome> createState() => _TempConverterHomeState();
}

class _TempConverterHomeState extends State<TempConverterHome> {
  final TextEditingController _controller = TextEditingController();

  String _sourceUnit = 'C';
  String _targetUnit = 'F';
  String _result = '';

  void _convert() {
    double? value = double.tryParse(_controller.text);
    if (value == null) {
      setState(() => _result = 'Introduceți o valoare numerică validă');
      return;
    }

    double celsius;
    // Conv la Celsius
    switch (_sourceUnit) { //butonul selectat la intrare
      case 'C':
        celsius = value;
        break;
      case 'F':
        celsius = (value - 32) * 5 / 9;
        break;
      case 'K':
        celsius = value - 273.15;
        break;
      default:
        celsius = value;
    }

    double result;
    // Conv de la Celsius la unitatea dorită
    switch (_targetUnit) {//butonul selectat la iesire
      case 'C':
        result = celsius;
        break;
      case 'F':
        result = celsius * 9 / 5 + 32;
        break;
      case 'K':
        result = celsius + 273.15;
        break;
      default:
        result = celsius;
    }

    setState(() => _result =
    '${value.toStringAsFixed(2)} $_sourceUnit = ${result.toStringAsFixed(2)} $_targetUnit');
  }

  Widget _buildRadioGroup(String group, String currentValue, Function(String?) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var unit in ['C', 'F', 'K'])
          Row(
            children: [
              Radio<String>(
                value: unit,
                groupValue: currentValue,
                onChanged: onChanged,
              ),
              Text(unit),
            ],
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Conversie Temperatură')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Introduceți temperatura',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Unitate sursă:'),
            _buildRadioGroup('source', _sourceUnit, (val) {
              setState(() => _sourceUnit = val!);
            }),
            const Text('Unitate destinație:'),
            _buildRadioGroup('target', _targetUnit, (val) {
              setState(() => _targetUnit = val!);
            }),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _convert, //cand apasam but se apeleaza convert
              child: const Text('Convert'),
            ),
            const SizedBox(height: 20),
            Text(
              _result,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
