# The Mystery of the Mad Drone — Drone Navigation Simulator

**The Mystery of the Mad Drone** is a Flutter-based simulation tool designed to control a drone's navigation within user-defined geographical boundaries. It provides a cost-effective solution for testing drone behaviors and navigation logic without requiring physical hardware.

---

## Features

- **Boundary Definition:** Define a specific search area using GPS coordinates (latitude and longitude).  
- **Real-time Simulation:** Pseudo Location Generator updates the drone’s position incrementally toward a target using timer-based logic.  
- **Dual-Map Visualization:** Toggle between OpenStreetMap street views and ArcGIS satellite imagery for flexible mapping.  
- **Interactive Navigation:**  
  - **SeekBars:** Fine-tune X (longitude) and Y (latitude) coordinates of the destination  
  - **GO Button:** Initiates drone movement toward the specified target  
  - **GET Button:** Displays the drone’s current coordinates in real time  
- **Customization:** Switch map types and marker styles (Drone icon or colored square)

---

## Implementation

- **Framework:** Flutter  
- **Language:** Dart  
- **Map Integration:** Flutter Map library rendering tiles from OpenStreetMap and ArcGIS  
- **Backend Logic:** Timer.periodic updates drone position every 100ms for smooth movement, calculates distance to destination, and updates marker on the map

---

## Challenges & Future Work

- **Current Challenges:**  
  - Accurate coordinate calculations  
  - Smooth real-time movement simulation  

- **Planned Enhancements:**  
  - Integration with actual drone hardware  
  - Advanced navigation algorithms  
  - Real-time TCP communication for remote control and data exchange

---

## Highlights

- Fully simulated drone navigation without hardware  
- Smooth real-time position updates using Flutter and Dart timers  
- Supports multiple map providers and customizable visualization  
- Demonstrates skills in mobile app development, real-time simulation, and mapping integration

---

