import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'dart:async';

class DroneControlPage extends StatefulWidget {
  final double lon1, lon2, lat1, lat2;

  const DroneControlPage({required this.lon1, required this.lon2, required this.lat1, required this.lat2});

  @override
  _DroneControlPageState createState() => _DroneControlPageState();
}

class _DroneControlPageState extends State<DroneControlPage> {
  double xCoord = 0.0; // Destination longitude
  double yCoord = 0.0; // Destination latitude
  String mapType = 'ST';
  String markerType = 'DR';
  double droneX = 0.0; // Current drone longitude
  double droneY = 0.0; // Current drone latitude
  double displayedX = 0.0; // Displayed longitude in message box
  double displayedY = 0.0; // Displayed latitude in message box
  Timer? _timer;
  bool isMoving = false; // to track if the drone is currently moving

  @override
  void initState() {
    super.initState();
    // the initial coordinates for the destination point are the center of the boundary of the map
    xCoord = (widget.lon1 + widget.lon2) / 2;
    yCoord = (widget.lat1 + widget.lat2) / 2;
    droneX = xCoord; // Start drone at the destination initially
    droneY = yCoord; // Start drone at the destination initially
  }

  void getDroneCoordinates() {
    setState(() {
      // Update displayed coordinates
      displayedX = droneX;
      displayedY = droneY;
    });
  }

  void toggleDroneMovement() {
    if (isMoving) {
      // Stop the drone movement
      _timer?.cancel();
    } else {
      // Start moving the drone towards the destination
      _timer = Timer.periodic(Duration(milliseconds: 100), (timer) {
        // Calculate the distance to the destination
        double distanceX = xCoord - droneX;
        double distanceY = yCoord - droneY;

        // Check if the drone has reached the destination
        if (distanceX.abs() < 0.0001 && distanceY.abs() < 0.0001) {
          timer.cancel(); // Stop the timer if the destination is reached
        } else {
          // Move the drone towards the destination (increased speed)
          droneX += distanceX * 0.05; // Move 5% towards the destination
          droneY += distanceY * 0.05; // Move 5% towards the destination
          setState(() {}); // Update the UI
        }
      });
    }
    setState(() {
      isMoving = !isMoving; // Toggle the moving state
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NAVIGATOR'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Map Display at the top
          Expanded(
            flex: 3,
            child: FlutterMap(
              options: MapOptions(center: LatLng(droneY, droneX), zoom: 15.0),
              children: [
                TileLayer(
                  urlTemplate: mapType == 'ST'
                      ? 'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png' // Minimalist map without labels
                      : 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
                  subdomains: ['a', 'b', 'c'],
                ),
                MarkerLayer(
                  markers: [
                    // Marker for the current drone position
                    Marker(
                      point: LatLng(droneY, droneX),
                      width: 40,
                      height: 40,
                      child: markerType == 'DR'
                          ? Image.asset('assets/drone.png')
                          : Container(height: 20, width: 20, color: Colors.orange),
                    ),
                    // Marker for the destination point (rhombus)
                    Marker(
                      point: LatLng(yCoord, xCoord),
                      width: 40,
                      height: 40,
                      child: Transform.rotate(
                        angle: 0.785398, // Rotate 45 degrees to create rhombus shape
                        child: Container(
                          height: 20,
                          width: 20,
                          color: Colors.red, // Red rhombus for the destination
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Sliders for X and Y coordinates
          _buildSlider("X", xCoord, widget.lon1, widget.lon2, (val) {
            setState(() => xCoord = val);
          }),
          _buildSlider("Y", yCoord, widget.lat1, widget.lat2, (val) {
            setState(() => yCoord = val);
          }),
          // Display Table with Coordinates
          Container(
            color: Colors.grey[300],
            padding: const EdgeInsets.all(8.0),
            child: Table(
              border: TableBorder.all(color: Colors.black),
              children: [
                TableRow(children: [_buildTableCell("LN"), _buildTableCell(displayedX.toStringAsFixed(5))]),
                TableRow(children: [_buildTableCell("LA"), _buildTableCell(displayedY.toStringAsFixed(5))]),
              ],
            ),
          ),
          // Buttons and Dropdowns
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: toggleDroneMovement, // Toggle movement on button press
                child: Text(isMoving ? 'STOP' : 'GO'), // Change button text based on state
              ),
              ElevatedButton(
                onPressed: getDroneCoordinates,
                child: const Text('GET'),
              ),
              DropdownButton<String>(
                value: markerType,
                items: const [
                  DropdownMenuItem(value: 'DR', child: Text('DR')),
                  DropdownMenuItem(value: 'SQ', child: Text('SQ')),
                ],
                onChanged: (value) {
                  setState(() => markerType = value!);
                },
              ),
              DropdownButton<String>(
                value: mapType,
                items: const [
                  DropdownMenuItem(value: 'ST', child: Text('ST')),
                  DropdownMenuItem(value: 'SA', child: Text('SA')),
                ],
                onChanged: (value) {
                  setState(() => mapType = value!);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper methods for sliders and table cells
  Widget _buildSlider(String label, double value, double min, double max, ValueChanged<double> onChanged) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: Colors.orange)),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: 100,
          onChanged: onChanged,
          activeColor: Colors.orange,
        ),
      ],
    );
  }

  Widget _buildTableCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(child: Text(text, style: const TextStyle(fontSize: 16))),
    );
  }
}
