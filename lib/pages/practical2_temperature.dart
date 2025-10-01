import 'package:flutter/material.dart';

class Practical2Temperature extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Practical 2: Temperature Converter',
      home: LoginScreen2(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LoginScreen2 extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.orange[600],
        centerTitle: true,
      ),
      backgroundColor: Colors.orange[50],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Enter your name'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Login'),
              onPressed: () {
                String name = nameController.text.trim();
                if (name.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DashboardScreen2(userName: name),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardScreen2 extends StatelessWidget {
  final String userName;
  DashboardScreen2({required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal[600],
        centerTitle: true,
      ),
      backgroundColor: Colors.teal[50],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Welcome, $userName!', style: TextStyle(fontSize: 22)),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Go to Temperature Converter'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TemperatureConverterScreen(userName: userName),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class TemperatureConverterScreen extends StatefulWidget {
  final String userName;
  TemperatureConverterScreen({required this.userName});

  @override
  State<TemperatureConverterScreen> createState() => _TemperatureConverterScreenState();
}

class _TemperatureConverterScreenState extends State<TemperatureConverterScreen> {
  final TextEditingController tempController = TextEditingController();
  String result = '';
  bool isCtoF = true;

  void convertTemperature() {
    double? input = double.tryParse(tempController.text);
    if (input == null) {
      setState(() {
        result = 'Please enter a valid number';
      });
      return;
    }
    double output;
    if (isCtoF) {
      output = (input * 9 / 5) + 32;
      setState(() {
        result = '$input °C = ${output.toStringAsFixed(2)} °F';
      });
    } else {
      output = (input - 32) * 5 / 9;
      setState(() {
        result = '$input °F = ${output.toStringAsFixed(2)} °C';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Temperature Converter', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.indigo[600],
        centerTitle: true,
      ),
      backgroundColor: Colors.indigo[50],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Text('Hello, ${widget.userName}!', style: TextStyle(fontSize: 18)),
            SizedBox(height: 30),
            TextField(
              controller: tempController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: isCtoF ? 'Enter temperature in °C' : 'Enter temperature in °F',
                border: OutlineInputBorder(),
                prefixIcon: Icon(isCtoF ? Icons.ac_unit : Icons.whatshot),
              ),
            ),
            SizedBox(height: 30),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Column(
                children: [
                  Text(
                    'Conversion Mode',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          'Celsius\nto\nFahrenheit',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: isCtoF ? Colors.indigo[600] : Colors.grey[600],
                            fontWeight: isCtoF ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ),
                      Switch(
                        value: isCtoF,
                        onChanged: (val) {
                          setState(() {
                            isCtoF = val;
                            result = '';
                            tempController.clear();
                          });
                        },
                        activeColor: Colors.indigo[600],
                      ),
                      Flexible(
                        child: Text(
                          'Fahrenheit\nto\nCelsius',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: !isCtoF ? Colors.indigo[600] : Colors.grey[600],
                            fontWeight: !isCtoF ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo[600],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Convert Temperature',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                onPressed: convertTemperature,
              ),
            ),
            SizedBox(height: 30),
            if (result.isNotEmpty)
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: result.contains('valid') ? Colors.red[50] : Colors.green[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: result.contains('valid') ? Colors.red[300]! : Colors.green[300]!,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      result.contains('valid') ? Icons.error : Icons.check_circle,
                      color: result.contains('valid') ? Colors.red[600] : Colors.green[600],
                      size: 30,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Result',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      result,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: result.contains('valid') ? Colors.red[700] : Colors.green[700],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}