import 'package:flutter/material.dart';

void main() {
  runApp(const BudgetApp());
}

class BudgetApp extends StatelessWidget {
  const BudgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Budget Calculator",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const BudgetCalculator(),
    );
  }
}

class BudgetCalculator extends StatefulWidget {
  const BudgetCalculator({super.key});

  @override
  State<BudgetCalculator> createState() => _BudgetCalculatorState();
}

class _BudgetCalculatorState extends State<BudgetCalculator> {
  final TextEditingController _incomeController = TextEditingController();
  final TextEditingController _rentController = TextEditingController();
  final TextEditingController _foodController = TextEditingController();
  final TextEditingController _transportController = TextEditingController();
  final TextEditingController _otherController = TextEditingController();

  String _message = "";
  Color _messageColor = Colors.black;

  void _calculateBalance() {
    double? income = double.tryParse(_incomeController.text);
    double? rent = double.tryParse(_rentController.text);
    double? food = double.tryParse(_foodController.text);
    double? transport = double.tryParse(_transportController.text);
    double? other = double.tryParse(_otherController.text);

    if (income == null || income <= 0) {
      setState(() {
        _message = "Please enter a valid positive income!";
        _messageColor = Colors.red;
      });
      return;
    }

    if (rent == null || food == null || transport == null || other == null) {
      setState(() {
        _message = "Please enter valid numbers for all expenses!";
        _messageColor = Colors.red;
      });
      return;
    }

    double balance = income - (rent + food + transport + other);

    setState(() {
      if (balance < 0) {
        _message = "Remaining Balance: ₹$balance\nYou are overspending!";
        _messageColor = Colors.red;
      } else {
        _message = "Remaining Balance: ₹$balance\nGood job! You saved money.";
        _messageColor = Colors.green;
      }
    });
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Budget Calculator"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildTextField(
              "Monthly Income",
              _incomeController,
              Icons.attach_money,
            ),
            const SizedBox(height: 12),
            _buildTextField("Rent / EMI", _rentController, Icons.home),
            const SizedBox(height: 12),
            _buildTextField("Food Expenses", _foodController, Icons.restaurant),
            const SizedBox(height: 12),
            _buildTextField(
              "Transport Expenses",
              _transportController,
              Icons.directions_bus,
            ),
            const SizedBox(height: 12),
            _buildTextField(
              "Other Expenses",
              _otherController,
              Icons.shopping_cart,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calculateBalance,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Calculate Balance",
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 20),
            if (_message.isNotEmpty)
              Text(
                _message,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _messageColor,
                ),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}
