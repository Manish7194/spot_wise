import 'package:flutter/material.dart';

class VehiclesScreen extends StatelessWidget {
  final String vehicleName = "FordExp";
  final String licensePlate = "ABC1234";
  final String parkedLocation = "Sector 18 Parking Lot, Noida";
  final String parkedTime = "Parked Since: 10:30 AM, March 17, 2025";
  final String vehicleImage =
      "Assets/images/FordExp.png"; // Add your vehicle image path here

  const VehiclesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white, // Dark theme
        appBar: AppBar(
          title:
              const Text("My Vehicle", style: TextStyle(color: Colors.black)),
          backgroundColor: Colors.white24, // Dark app bar
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              const SizedBox(height: 10),

              // Vehicle Image Representation
              Container(
                height: MediaQuery.of(context).size.height * 0.4, // Adjust size
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white, // Set background to black
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    vehicleImage,
                    fit: BoxFit.cover, // Maintain aspect ratio
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                vehicleName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 15),

              // License Plate & Parking Information
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("License Plate",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black26)),
                    Text(licensePlate,
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black26)),
                    const SizedBox(height: 15),
                    const Text("Parked Location",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black38)),
                    Text(parkedLocation,
                        style: const TextStyle(
                            fontSize: 18, color: Colors.black45)),
                    const SizedBox(height: 15),
                    Text(parkedTime,
                        style: const TextStyle(
                            fontSize: 16,
                            fontStyle: FontStyle.italic,
                            color: Colors.black45)),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Status & Control Icons
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.lock,
                      color: Colors.black54, size: 28), // Lock Icon
                  Icon(Icons.lightbulb_outline,
                      color: Colors.black45, size: 28), // Headlights
                  Icon(Icons.volume_up,
                      color: Colors.black87, size: 28), // Horn
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ));
  }
}
