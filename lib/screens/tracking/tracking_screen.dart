

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';

class TrackingScreen extends StatefulWidget {
      TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  int _currentStep = 1;
  final Completer<GoogleMapController> _mapController = Completer();

  
  static const LatLng _restaurant = LatLng(14.6928, -17.4467); 
  static const LatLng _client = LatLng(14.7005, -17.4692); 
  LatLng _livreur = const LatLng(14.6928, -17.4467);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _simulateDeliveryProgress();
    _simulateLivreurMovement();
  }

  
  void _simulateDeliveryProgress() {
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      if (_currentStep < 3) {
        setState(() => _currentStep++);
        _simulateDeliveryProgress();
      }
    });
  }

  
  void _simulateLivreurMovement() {
    const step = 0.0004; 
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      setState(() {
        if (_livreur.latitude < _client.latitude &&
            _livreur.longitude > _client.longitude) {
          _livreur = LatLng(
            _livreur.latitude + step,
            _livreur.longitude - step,
          );
        } else {
          _timer?.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Set<Marker> markers = {
       Marker(
        markerId: MarkerId('restaurant'),
        position: _restaurant,
        infoWindow: InfoWindow(title: 'Restaurant'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
      ),
      Marker(
        markerId: const MarkerId('livreur'),
        position: _livreur,
        infoWindow: const InfoWindow(title: 'Livreur'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      ),
       Marker(
        markerId: MarkerId('client'),
        position: _client,
        infoWindow: InfoWindow(title: 'Client'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
      ),
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text("Suivi de ma commande"),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: Column(
        children: [
          
          Expanded(
            flex: 3,
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: _restaurant,
                zoom: 13.5,
              ),
              markers: markers,
              onMapCreated: (controller) {
                _mapController.complete(controller);
              },
              myLocationEnabled: false,
              zoomControlsEnabled: false,
            ),
          ),

          
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.grey[100],
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    _getStatusText(),
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: Stepper(
                      currentStep: _currentStep - 1,
                      controlsBuilder: (context, _) => const SizedBox.shrink(),
                      steps: [
                        Step(
                          title: const Text('Préparation'),
                          content:
                              const Text('Votre commande est en préparation.'),
                          isActive: _currentStep >= 1,
                          state: _currentStep > 1
                              ? StepState.complete
                              : StepState.indexed,
                        ),
                        Step(
                          title: const Text('En route'),
                          content:
                              const Text('Le livreur se dirige vers vous.'),
                          isActive: _currentStep >= 2,
                          state: _currentStep > 2
                              ? StepState.complete
                              : StepState.indexed,
                        ),
                        Step(
                          title: const Text('Livrée'),
                          content: const Text('Bon appétit 🍽️'),
                          isActive: _currentStep >= 3,
                          state: _currentStep == 3
                              ? StepState.complete
                              : StepState.indexed,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // 🏠 Retour accueil
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                            context, AppRoutes.home);
                      },
                      icon:
                          const Icon(Icons.home_outlined, color: Colors.white),
                      label: const Text(
                        "Retour à l'accueil",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusText() {
    switch (_currentStep) {
      case 1:
        return "Votre commande est en préparation 🍳";
      case 2:
        return "Le livreur est en route 🚴‍♂️";
      case 3:
        return "Commande livrée ✅";
      default:
        return "";
    }
  }
}
