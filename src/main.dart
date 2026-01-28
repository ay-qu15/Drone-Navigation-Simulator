import 'dart:math';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'DroneControlPage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BoundaryPage(),
    );
  }
}

// PAGE 1: Input Page
class BoundaryPage extends StatefulWidget {
  @override
  _BoundaryPageState createState() => _BoundaryPageState();
}

class _BoundaryPageState extends State<BoundaryPage> {
  TextEditingController lon1Controller = TextEditingController();
  TextEditingController lon2Controller = TextEditingController();
  TextEditingController lat1Controller = TextEditingController();
  TextEditingController lat2Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GET MAP'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Image.asset(
              'assets/drone.png',
              width: 100,  // Adjust the size as needed
              height: 100, // Adjust the size as needed
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _buildInputField("LN0", lon1Controller)),
                Expanded(child: _buildInputField("LN1", lon2Controller)),
              ],
            ),
            Row(
              children: [
                Expanded(child: _buildInputField("LA0", lat1Controller)),
                Expanded(child: _buildInputField("LA1", lat2Controller)),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_validateInputs()) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DroneControlPage(
                        lon1: double.parse(lon1Controller.text),
                        lon2: double.parse(lon2Controller.text),
                        lat1: double.parse(lat1Controller.text),
                        lat2: double.parse(lat2Controller.text),
                      ),
                    ),
                  );
                }
              },
              child: const Text('GET MAP'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: label,
        ),
      ),
    );
  }

  bool _validateInputs() {
    if (lon1Controller.text.isEmpty || lon2Controller.text.isEmpty || lat1Controller.text.isEmpty || lat2Controller.text.isEmpty) {
      _showError("All fields are required.");
      return false;
    }
    return true;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}
