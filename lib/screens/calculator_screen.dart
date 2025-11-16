import 'package:flutter/material.dart';
import '../widgets/calc_button.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  String _equation = '';
  double _num1 = 0;
  double _num2 = 0;
  String _operation = '';

  void _pressNumber(String number) {
    setState(() {
      if (_display == '0') {
        _display = number;
      } else {
        _display += number;
      }
    });
  }

  void _pressClear() {
    setState(() {
      _display = '0';
      _equation = '';
      _operation = '';
      _num1 = 0;
      _num2 = 0;
    });
  }

  void _pressCE() {
    setState(() {
      if (_display.length > 1) {
        _display = _display.substring(0, _display.length - 1);
      } else {
        _display = '0';
      }
    });
  }

  void _pressOperation(String op) {
    setState(() {
      _num1 = double.tryParse(_display) ?? 0;
      _operation = op;
      _equation = '$_display $op';
      _display = '0';
    });
  }

  void _pressEqual() {
    setState(() {
      _num2 = double.tryParse(_display) ?? 0;

      double result = 0;

      switch (_operation) {
        case '+':
          result = _num1 + _num2;
          break;
        case '-':
          result = _num1 - _num2;
          break;
        case '×':
          result = _num1 * _num2;
          break;
        case '÷':
          if (_num2 == 0) {
            _display = 'Error';
            return;
          }
          result = _num1 / _num2;
          break;
      }

      _display = result.toString();
      _equation = '';
      _operation = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Display Area
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _equation,
                    style: TextStyle(fontSize: 20, color: Colors.white60),
                  ),
                  Text(
                    _display,
                    style: TextStyle(fontSize: 48, color: Colors.white),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Buttons Grid
            Expanded(
              flex: 5,
              child: GridView.count(
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                crossAxisCount: 4,
                children: [
                  CalcButton(label: 'C', color: Colors.red, onTap: _pressClear),
                  CalcButton(label: 'CE', color: Colors.red, onTap: _pressCE),
                  CalcButton(
                    label: '%',
                    color: Color(0xFF4F5D75),
                    onTap: () {},
                  ),
                  CalcButton(
                    label: '÷',
                    color: Color(0xFFEF8354),
                    onTap: () => _pressOperation('÷'),
                  ),

                  CalcButton(
                    label: '7',
                    color: Color(0xFF4F5D75),
                    onTap: () => _pressNumber('7'),
                  ),
                  CalcButton(
                    label: '8',
                    color: Color(0xFF4F5D75),
                    onTap: () => _pressNumber('8'),
                  ),
                  CalcButton(
                    label: '9',
                    color: Color(0xFF4F5D75),
                    onTap: () => _pressNumber('9'),
                  ),
                  CalcButton(
                    label: '×',
                    color: Color(0xFFEF8354),
                    onTap: () => _pressOperation('×'),
                  ),

                  CalcButton(
                    label: '4',
                    color: Color(0xFF4F5D75),
                    onTap: () => _pressNumber('4'),
                  ),
                  CalcButton(
                    label: '5',
                    color: Color(0xFF4F5D75),
                    onTap: () => _pressNumber('5'),
                  ),
                  CalcButton(
                    label: '6',
                    color: Color(0xFF4F5D75),
                    onTap: () => _pressNumber('6'),
                  ),
                  CalcButton(
                    label: '-',
                    color: Color(0xFFEF8354),
                    onTap: () => _pressOperation('-'),
                  ),

                  CalcButton(
                    label: '1',
                    color: Color(0xFF4F5D75),
                    onTap: () => _pressNumber('1'),
                  ),
                  CalcButton(
                    label: '2',
                    color: Color(0xFF4F5D75),
                    onTap: () => _pressNumber('2'),
                  ),
                  CalcButton(
                    label: '3',
                    color: Color(0xFF4F5D75),
                    onTap: () => _pressNumber('3'),
                  ),
                  CalcButton(
                    label: '+',
                    color: Color(0xFFEF8354),
                    onTap: () => _pressOperation('+'),
                  ),

                  CalcButton(
                    label: '0',
                    color: Color(0xFF4F5D75),
                    onTap: () => _pressNumber('0'),
                  ),
                  CalcButton(
                    label: '.',
                    color: Color(0xFF4F5D75),
                    onTap: () {},
                  ),
                  CalcButton(
                    label: '±',
                    color: Color(0xFF4F5D75),
                    onTap: () {},
                  ),
                  CalcButton(
                    label: '=',
                    color: Colors.green,
                    onTap: _pressEqual,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
