# The Mystery of the Mad Drone — Drone Navigation Simulator

**The Mystery of the Mad Drone** is a Flutter-based drone navigation simulator. It allows users to define flight boundaries, control a drone’s movement in real time, and visualize its position on both street and satellite maps. The system provides an interactive and cost-effective platform for testing navigation algorithms and UI controls without requiring physical drone hardware.

---

## Features

- **Boundary Definition:** Define a flight area using minimum and maximum latitude/longitude values  
- **Real-time Simulation:** Drone position is updated smoothly every 100ms using a timer-based "Pseudo Location Generator"  
- **Dual-Map Visualization:** Toggle between:
  - OpenStreetMap (street view)  
  - ArcGIS satellite imagery  
- **Interactive Controls:**  
  - **SeekBars (Sliders):** Fine-tune destination coordinates  
  - **GO Button:** Start drone movement toward target  
  - **STOP Button:** Pause drone movement  
  - **GET Button:** Display the drone's current coordinates in real time  
  - **Dropdowns:** Switch marker style (Drone icon or square) and map type (ST/SA)  

---

## Implementation

- **Framework:** Flutter  
- **Language:** Dart  
- **Map Integration:**  
  - Uses the [Flutter Map](https://pub.dev/packages/flutter_map) library  
  - Renders tiles from **OpenStreetMap** for standard street view  
  - Uses **ArcGIS satellite imagery** for high-resolution aerial view  
- **Drone Movement Logic:**  
  - `Timer.periodic` updates the drone’s coordinates every 100ms  
  - Calculates incremental movement toward the target for smooth animation  
  - State management tracks whether the drone is moving or paused  
- **UI & Visualization:**  
  - Current drone and destination positions represented with customizable markers  
  - Coordinates displayed in a table for real-time monitoring  
  - Sliders allow live adjustment of target coordinates  

---

## Highlights

- Fully simulated drone navigation without physical hardware  
- Real-time, smooth drone movement using Flutter timers and state management  
- Dual-map visualization demonstrates integration with multiple map tile sources  
- Customizable markers and map types provide flexible simulation scenarios  
- Demonstrates skills in **mobile development, map API integration, and interactive UI design**

---

## Future Work

- Integrate with actual drone hardware for real-world testing  
- Implement advanced navigation algorithms (e.g., path planning, obstacle avoidance)  
- Add real-time TCP communication for remote control and telemetry  

---

