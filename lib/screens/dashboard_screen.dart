import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class DashboardScreen extends StatelessWidget {
  // Données statiques de l'utilisateur connecté
  final Map<String, dynamic> userData = {
    'nom': 'Rakoto',
    'prenom': 'Jean',
    'email': 'rakoto@gmail.com',
    'contact': '0344450043',
    'ville': 'Antananarivo',
    'dateNaissance': '1 janvier 1998'
  };

  DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Définition de la couleur secondaire
    const Color secondaryColor = Color.fromRGBO(53, 129, 135, 1);

    // Coordonnées d'Antananarivo, Madagascar
    final LatLng antananarivo = LatLng(-18.8792, 47.5079);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
          // Carte interactive (remplit tout l'écran)
          FlutterMap(
            options: MapOptions(
              center: antananarivo, // Centrer sur Antananarivo
              zoom: 12.0, // Niveau de zoom
            ),
            children: [
              // Couche de tuiles OpenStreetMap
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.roadwatchmada.app',
              ),
              // Marqueur pour Antananarivo
              MarkerLayer(
                markers: [
                  Marker(
                    point: antananarivo,
                    builder: (ctx) => Icon(
                      Icons.location_pin,
                      color: secondaryColor,
                      size: 40,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // En-tête en superposition
          Positioned(
            top: 40,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: secondaryColor,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Row(
                children: [
                  // Icône de main qui fait coucou
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.waving_hand,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Bonjour!',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                      Text(
                        userData['prenom'],
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.notifications, color: Colors.white),
                    onPressed: () {
                      print('Notifications');
                    },
                  ),
                ],
              ),
            ),
          ),

          // Menu en superposition en bas de l'écran
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Option 1: Signaler
                  MenuOption(
                    icon: Icons.report_problem,
                    label: 'Signaler',
                    color: secondaryColor,
                    onTap: () {
                      print('Option Signaler sélectionnée');
                    },
                  ),

                  // Option 2: Itinéraire
                  MenuOption(
                    icon: Icons.directions,
                    label: 'Itinéraire',
                    color: secondaryColor,
                    onTap: () {
                      print('Option Itinéraire sélectionnée');
                    },
                  ),

                  // Option 3: Profile
                  MenuOption(
                    icon: Icons.person,
                    label: 'Profile',
                    color: secondaryColor,
                    onTap: () {
                      print('Option Profile sélectionnée');
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget personnalisé pour les options du menu
class MenuOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const MenuOption({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: color,
                width: 2,
              ),
            ),
            child: Icon(
              icon,
              size: 28,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}